/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Entrypoint for P-384 ECC core operations.
 *
 * Modes:
 * 0x4001: EccScalarMult    R = d * S
 * 0x4002: EccPointAdd      R = S + Q
 * 0x4003: EccDoubleScalar  R = d*S + u*Q
 * 0x4004: EccCurveInit     validate curve_id == P384
 * 0x4005: EccBaseMult      R = d * G
 */

.equ MODE_SCALAR_MULT,   1
.equ MODE_POINT_ADD,     2
.equ MODE_DOUBLE_SCALAR, 3
.equ MODE_CURVE_INIT,    4
.equ MODE_BASE_MULT,     5

.equ CURVE_ID_P384,      0x200

.globl MODE_SCALAR_MULT
.globl MODE_POINT_ADD
.globl MODE_DOUBLE_SCALAR
.globl MODE_CURVE_INIT
.globl MODE_BASE_MULT

.section .text.start
.globl start
start:
  la    x2, mode
  lw    x2, 0(x2)

  addi  x3, x0, MODE_SCALAR_MULT
  beq   x2, x3, do_scalar_mult

  addi  x3, x0, MODE_POINT_ADD
  beq   x2, x3, do_point_add

  addi  x3, x0, MODE_DOUBLE_SCALAR
  beq   x2, x3, do_double_scalar

  addi  x3, x0, MODE_CURVE_INIT
  beq   x2, x3, do_curve_init

  addi  x3, x0, MODE_BASE_MULT
  beq   x2, x3, do_base_mult

  unimp
  unimp
  unimp

/**
 * Helper: zero 64 bytes at address x10.
 */
_zero_64:
  li    x3, 16
  loop  x3, 2
    sw    x0, 0(x10)
    addi  x10, x10, 4
  ret

/**
 * Helper: copy 64 bytes from dmem[x10] to dmem[x11].
 */
_copy_64:
  li    x3, 16
  loop  x3, 4
    lw    x4, 0(x10)
    sw    x4, 0(x11)
    addi  x10, x10, 4
    addi  x11, x11, 4
  ret

/**
 * Helper: load an affine point into projective coordinates (z=1)
 * at scratchpad + offset(x12).
 * Inputs: x10=ptr to x, x11=ptr to y, x12=scratchpad offset.
 * Clobbers x2, x3, x4.
 */
_store_aff_proj:
  /* Load x into w6, w7 */
  li    x2, 6
  bn.lid x2++, 0(x10)
  bn.lid x2, 32(x10)

  /* Load y into w8, w9 */
  li    x2, 8
  bn.lid x2++, 0(x11)
  bn.lid x2, 32(x11)

  /* z = 1 */
  bn.addi w10, w31, 1
  bn.xor  w11, w11, w11

  /* Store 6 WDRs to scratchpad + offset */
  la    x3, scratchpad
  add   x3, x3, x12
  li    x2, 6
  bn.sid x2, 0(x3)
  li    x2, 7
  bn.sid x2, 32(x3)
  li    x2, 8
  bn.sid x2, 64(x3)
  li    x2, 9
  bn.sid x2, 96(x3)
  li    x2, 10
  bn.sid x2, 128(x3)
  li    x2, 11
  bn.sid x2, 160(x3)
  ret

/**
 * Helper: setup common P-384 context.
 * Loads p384_n into w10,w11 and p384_p into w12,w13.
 * Sets x28 = p384_b, x30 = scratchpad.
 * Clobbers x2, x3, x4.
 */
_setup_p384:
  /* load domain parameter n (order of base point)
     [w11, w10] = n = dmem[p384_n] */
  li    x2, 10
  la    x3, p384_n
  bn.lid x2++, 0(x3)
  bn.lid x2, 32(x3)

  /* load domain parameter p (modulus)
     [w13, w12] = p = dmem[p384_p] */
  li    x2, 12
  la    x3, p384_p
  bn.lid x2++, 0(x3)
  bn.lid x2, 32(x3)

  /* set dmem pointer to domain parameter b */
  la    x28, p384_b

  /* set dmem pointer to scratchpad */
  la    x30, scratchpad

  ret

/**
 * Helper: store affine result from w25-w28 to rx, ry.
 * Clobbers x2, x3.
 */
_store_result:
  li    x2, 25
  la    x3, rx
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)
  li    x2, 27
  la    x3, ry
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)
  ret

/**
 * EccBaseMult: R = d * G
 *
 * @param[in]  dmem[scalar_d]: scalar d (48 bytes, 384-bit, 512-bit aligned top zero)
 * @param[out] dmem[rx]:       affine x of R
 * @param[out] dmem[ry]:       affine y of R
 */
do_base_mult:
  bn.xor w31, w31, w31

  /* Copy scalar_d to k0, zero k1 */
  la    x10, scalar_d
  la    x11, k0
  jal   x1, _copy_64
  la    x10, k1
  jal   x1, _zero_64

  /* Setup P-384 context */
  jal   x1, _setup_p384

  /* Set input point to base point G */
  la    x20, p384_gx
  la    x21, p384_gy

  /* Set scalar pointers */
  la    x17, k0
  la    x19, k1

  /* Compute d * G */
  jal   x1, scalar_mult_int_p384
  jal   x1, proj_to_affine_p384

  /* Store result */
  jal   x1, _store_result

  ecall

/**
 * EccScalarMult: R = d * S
 *
 * @param[in]  dmem[scalar_d]: scalar d (64 bytes)
 * @param[in]  dmem[px]:       affine x of S
 * @param[in]  dmem[py]:       affine y of S
 * @param[out] dmem[rx]:       affine x of R
 * @param[out] dmem[ry]:       affine y of R
 */
do_scalar_mult:
  bn.xor w31, w31, w31

  /* Copy scalar_d to k0, zero k1 */
  la    x10, scalar_d
  la    x11, k0
  jal   x1, _copy_64
  la    x10, k1
  jal   x1, _zero_64

  /* Setup P-384 context */
  jal   x1, _setup_p384

  /* Set input point */
  la    x20, px
  la    x21, py

  /* Set scalar pointers */
  la    x17, k0
  la    x19, k1

  /* Compute d * S */
  jal   x1, scalar_mult_int_p384
  jal   x1, proj_to_affine_p384

  /* Store result */
  jal   x1, _store_result

  ecall

/**
 * EccPointAdd: R = S + Q
 *
 * @param[in]  dmem[px]:  affine x of S
 * @param[in]  dmem[py]:  affine y of S
 * @param[in]  dmem[qx]:  affine x of Q
 * @param[in]  dmem[qy]:  affine y of Q
 * @param[out] dmem[rx]:  affine x of R
 * @param[out] dmem[ry]:  affine y of R
 */
do_point_add:
  bn.xor w31, w31, w31

  /* Setup P-384 context */
  jal   x1, _setup_p384

  /* Convert S to projective at scratchpad+0 */
  la    x10, px
  la    x11, py
  li    x12, 0
  jal   x1, _store_aff_proj

  /* Convert Q to projective at scratchpad+192 */
  la    x10, qx
  la    x11, qy
  li    x12, 192
  jal   x1, _store_aff_proj

  /* Setup Barrett regfile pointers for proj_add_p384 */
  li    x22, 10
  li    x23, 11
  li    x24, 16
  li    x25, 17

  /* Set point pointers */
  la    x26, scratchpad
  addi  x27, x26, 192

  /* Add points */
  jal   x1, proj_add_p384

  /* Convert back to affine */
  jal   x1, proj_to_affine_p384

  /* Store result */
  jal   x1, _store_result

  ecall

/**
 * EccDoubleScalar: R = d*S + u*Q
 *
 * @param[in]  dmem[scalar_d]: scalar d (64 bytes)
 * @param[in]  dmem[scalar_u]: scalar u (64 bytes)
 * @param[in]  dmem[px]:       affine x of S
 * @param[in]  dmem[py]:       affine y of S
 * @param[in]  dmem[qx]:       affine x of Q
 * @param[in]  dmem[qy]:       affine y of Q
 * @param[out] dmem[rx]:       affine x of R
 * @param[out] dmem[ry]:       affine y of R
 */
do_double_scalar:
  bn.xor w31, w31, w31

  /* Compute T1 = d * S */
  la    x10, scalar_d
  la    x11, k0
  jal   x1, _copy_64
  la    x10, k1
  jal   x1, _zero_64

  jal   x1, _setup_p384

  la    x20, px
  la    x21, py
  la    x17, k0
  la    x19, k1
  jal   x1, scalar_mult_int_p384
  jal   x1, proj_to_affine_p384

  /* Save T1 to rx/ry (result area, won't be needed until final store) */
  li    x2, 25
  la    x3, rx
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)
  li    x2, 27
  la    x3, ry
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)

  /* Compute T2 = u * Q */
  la    x10, scalar_u
  la    x11, k0
  jal   x1, _copy_64
  la    x10, k1
  jal   x1, _zero_64

  jal   x1, _setup_p384

  la    x20, qx
  la    x21, qy
  la    x17, k0
  la    x19, k1
  jal   x1, scalar_mult_int_p384
  jal   x1, proj_to_affine_p384

  /* Save T2 back to qx/qy */
  li    x2, 25
  la    x3, qx
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)
  li    x2, 27
  la    x3, qy
  bn.sid x2++, 0(x3)
  bn.sid x2, 32(x3)

  /* Restore T1 from rx/ry to px/py */
  la    x10, rx
  la    x11, px
  jal   x1, _copy_64
  la    x10, ry
  la    x11, py
  jal   x1, _copy_64

  /* Now add T1 + T2: px/py + qx/qy */
  jal   x1, _setup_p384

  la    x10, px
  la    x11, py
  li    x12, 0
  jal   x1, _store_aff_proj

  la    x10, qx
  la    x11, qy
  li    x12, 192
  jal   x1, _store_aff_proj

  li    x22, 10
  li    x23, 11
  li    x24, 16
  li    x25, 17

  la    x26, scratchpad
  addi  x27, x26, 192
  jal   x1, proj_add_p384
  jal   x1, proj_to_affine_p384

  jal   x1, _store_result

  ecall

/**
 * EccCurveInit: validate curve_id == P384.
 *
 * @param[in]  dmem[curve_id]: requested curve ID
 * @param[out] dmem[ok]:       1 if valid, 0 otherwise
 */
do_curve_init:
  la    x2, curve_id
  lw    x3, 0(x2)
  addi  x4, x0, CURVE_ID_P384
  sub   x3, x3, x4

  la    x2, ok
  beq   x3, x0, _curve_match
  sw    x0, 0(x2)
  jal   x0, _curve_done
_curve_match:
  addi  x3, x0, 1
  sw    x3, 0(x2)
_curve_done:
  ecall

/* DMEM layout */
.section .bss

/* Operation mode. */
.globl mode
.balign 4
mode:
  .zero 4

/* Curve identifier. */
.globl curve_id
.balign 4
curve_id:
  .zero 4

/* Success/failure indicator. */
.globl ok
.balign 4
ok:
  .zero 4

/* Scalar d (384-bit = 64 bytes). */
.globl scalar_d
.balign 32
scalar_d:
  .zero 64

/* Scalar u for double-scalar multiplication. */
.globl scalar_u
.balign 32
scalar_u:
  .zero 64

/* Input point S x-coordinate / result x. */
.globl px
.balign 32
px:
  .zero 64

/* Input point S y-coordinate / result y. */
.globl py
.balign 32
py:
  .zero 64

/* Second point Q for point-add / double-scalar-mult. */
.globl qx
.balign 32
qx:
  .zero 64

.globl qy
.balign 32
qy:
  .zero 64

/* Result coordinates. */
.globl rx
.balign 32
rx:
  .zero 64

.globl ry
.balign 32
ry:
  .zero 64

/* Scalar shares for scalar mult. */
.globl k0
.balign 32
k0:
  .zero 64

.globl k1
.balign 32
k1:
  .zero 64

/* Scratchpad memory (704 bytes as required by P-384 routines). */
.balign 32
.globl scratchpad
scratchpad:
  .zero 704
