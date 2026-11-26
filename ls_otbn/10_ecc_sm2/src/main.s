/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Entrypoint for SM2 ECC core operations.
 *
 * SM2 uses the same prime field as P-256 but different curve parameter 'b'.
 * Modes:
 * 0x3001: EccScalarMult    R = d * S
 * 0x3002: EccPointAdd      R = S + Q
 * 0x3003: EccDoubleScalar  R = d*S + u*Q
 * 0x3004: EccCurveInit     validate curve_id == SM2
 * 0x3005: EccBaseMult      R = d * G
 */

.equ MODE_SCALAR_MULT,   1
.equ MODE_POINT_ADD,     2
.equ MODE_DOUBLE_SCALAR, 3
.equ MODE_CURVE_INIT,    4
.equ MODE_BASE_MULT,     5

.equ CURVE_ID_SM2,       0x200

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
 * Helper: load field modulus p into MOD WSR, Barrett constant u_p into w28,
 * and curve parameter b into w27. Clobbers x2, x3.
 */
_setup_sm2_field:
  bn.xor    w31, w31, w31

  li        x2, 29
  la        x3, p256_p
  bn.lid    x2, 0(x3)
  bn.wsrw   MOD, w29

  li        x2, 28
  la        x3, p256_u_p
  bn.lid    x2, 0(x3)

  li        x2, 27
  la        x3, p256_b
  bn.lid    x2, 0(x3)

  ret

/**
 * Helper: copy 32 bytes from scalar_d to d0, zero the next 32 bytes.
 */
_copy_scalar_to_share:
  li    x3, 8
  loop  x3, 4
    lw    x4, 0(x10)
    sw    x4, 0(x11)
    addi  x10, x10, 4
    addi  x11, x11, 4

  li    x3, 8
  loop  x3, 2
    sw    x0, 0(x11)
    addi  x11, x11, 4

  ret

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
 * Helper: load scalar shares d0/d1 from DMEM into WDRs w0-w3.
 * Clobbers x2, x3, x10.
 */
_load_shares:
  la    x10, d0
  li    x2, 0
  bn.lid x2, 0(x10)
  li    x2, 1
  bn.lid x2, 32(x10)
  la    x10, d1
  li    x2, 2
  bn.lid x2, 0(x10)
  li    x2, 3
  bn.lid x2, 32(x10)
  ret

/**
 * EccScalarMult: R = d * S
 */
do_scalar_mult:
  bn.xor w31, w31, w31

  la    x10, scalar_d
  la    x11, d0
  jal   x1, _copy_scalar_to_share
  la    x10, d1
  jal   x1, _zero_64
  jal   x1, _load_shares

  la    x21, x
  la    x22, y
  jal   x1, scalar_mult_int
  jal   x1, proj_to_affine

  li    x2, 11
  la    x21, x
  bn.sid x2++, 0(x21)
  la    x22, y
  bn.sid x2, 0(x22)

  ecall

/**
 * EccPointAdd: R = S + Q
 */
do_point_add:
  bn.xor w31, w31, w31

  jal   x1, _setup_sm2_field

  li    x2, 8
  la    x3, x
  bn.lid x2++, 0(x3)
  la    x3, y
  bn.lid x2++, 0(x3)
  bn.addi w10, w31, 1

  li    x2, 11
  la    x3, point_q_x
  bn.lid x2++, 0(x3)
  la    x3, point_q_y
  bn.lid x2++, 0(x3)
  bn.addi w13, w31, 1

  jal   x1, proj_add

  bn.mov w8, w11
  bn.mov w9, w12
  bn.mov w10, w13

  jal   x1, proj_to_affine

  li    x2, 11
  la    x21, x
  bn.sid x2++, 0(x21)
  la    x22, y
  bn.sid x2, 0(x22)

  ecall

/**
 * EccDoubleScalar: R = d*S + u*Q
 */
do_double_scalar:
  bn.xor w31, w31, w31

  /* Compute T1 = d*S */
  la    x10, scalar_d
  la    x11, d0
  jal   x1, _copy_scalar_to_share
  la    x10, d1
  jal   x1, _zero_64
  jal   x1, _load_shares

  la    x21, x
  la    x22, y
  jal   x1, scalar_mult_int

  li    x2, 8
  la    x3, k0
  bn.sid x2++, 0(x3)
  bn.sid x2++, 32(x3)
  bn.sid x2, 64(x3)

  /* Compute T2 = u*Q */
  la    x10, scalar_u
  la    x11, d0
  jal   x1, _copy_scalar_to_share
  la    x10, d1
  jal   x1, _zero_64
  jal   x1, _load_shares

  la    x21, point_q_x
  la    x22, point_q_y
  jal   x1, scalar_mult_int

  li    x2, 11
  la    x3, k0
  bn.lid x2++, 0(x3)
  bn.lid x2++, 32(x3)
  bn.lid x2, 64(x3)

  jal   x1, _setup_sm2_field

  jal   x1, proj_add

  bn.mov w8, w11
  bn.mov w9, w12
  bn.mov w10, w13

  jal   x1, proj_to_affine

  li    x2, 11
  la    x21, x
  bn.sid x2++, 0(x21)
  la    x22, y
  bn.sid x2, 0(x22)

  ecall

/**
 * EccCurveInit: validate curve_id == SM2.
 */
do_curve_init:
  la    x2, curve_id
  lw    x3, 0(x2)
  addi  x4, x0, CURVE_ID_SM2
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

/**
 * EccBaseMult: R = d * G
 */
do_base_mult:
  bn.xor w31, w31, w31

  la    x10, scalar_d
  la    x11, d0
  jal   x1, _copy_scalar_to_share
  la    x10, d1
  jal   x1, _zero_64

  jal   x1, p256_base_mult

  ecall

/* DMEM layout (same as P256 for consistency) */
.bss

.globl mode
.balign 4
mode:
  .zero 4

.globl curve_id
.balign 4
curve_id:
  .zero 4

.globl ok
.balign 4
ok:
  .zero 4

.globl scalar_d
.balign 32
scalar_d:
  .zero 64

.globl scalar_u
.balign 32
scalar_u:
  .zero 64

.globl x
.balign 32
x:
  .zero 32

.globl y
.balign 32
y:
  .zero 32

.globl point_q_x
.balign 32
point_q_x:
  .zero 32

.globl point_q_y
.balign 32
point_q_y:
  .zero 32

.globl d0
.balign 32
d0:
  .zero 64

.globl d1
.balign 32
d1:
  .zero 64

.section .scratchpad

.globl k0
.balign 32
k0:
  .zero 64

.globl k1
.balign 32
k1:
  .zero 64
