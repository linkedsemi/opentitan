/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */
/*
 *   P-384 generic double scalar multiplication: R = a*P + b*Q.
 *
 *   Uses Shamir's trick: a single 384-bit double-and-add loop over both
 *   scalars, with P+Q precomputed once. Unlike the constant-time single
 *   scalar multiplication, this routine is VARIABLE TIME w.r.t. the scalars
 *   (time depends on popcount(a|b)). It is intended for PUBLIC scalars such
 *   as ECDSA verification's u1/u2, not for secret keys.
 */

 .section .text

/**
 * Store an affine point in projective coordinates (z = 1).
 *
 * @param[in]  x10: pointer to affine x-coordinate in dmem
 * @param[in]  x11: pointer to affine y-coordinate in dmem
 * @param[in]  x12: pointer to destination (writes 6 WDRs, advances x12)
 * @param[in]  w31: all-zero
 * @param[out] x12: next dmem address after the stored point
 *
 * clobbered registers: x2, x12, w6..w11
 */
store_aff_proj:
  /* load point */
  li        x2, 6
  bn.lid    x2++, 0(x10)
  bn.lid    x2++, 32(x10)
  bn.lid    x2++, 0(x11)
  bn.lid    x2++, 32(x11)
  bn.addi   w10, w31, 1
  bn.xor    w11, w11, w11

  /* store point */
  li        x2, 6
  loopi 6, 2
    bn.sid    x2, 0(x12++)
    addi      x2, x2, 1
  nop

  ret

/**
 * Store the projective point in [w30:w25] to dmem[x12].
 *
 * @param[in]  x12: pointer to destination (writes 6 WDRs, advances x12)
 * @param[in]  [w26,w25]: x, [w28,w27]: y, [w30,w29]: z
 * @param[out] x12: next dmem address after the stored point
 *
 * clobbered registers: x2, x12
 */
store_proj:
  li        x2, 25
  loopi 6, 2
    bn.sid    x2, 0(x12++)
    addi      x2, x2, 1
  nop
  ret

/**
 * P-384 generic double scalar multiplication.
 *
 * Returns R = a*P + b*Q in affine coordinates, where:
 *   a = dmem[scalar_d], b = dmem[scalar_u]   (384-bit, little-endian)
 *   P = (dmem[px], dmem[py]), Q = (dmem[qx], dmem[qy])  (affine)
 * Result stored in dmem[rx], dmem[ry].
 *
 * Scalars a, b are PUBLIC; this routine is variable time.
 *
 * Scratchpad layout (896 bytes at 'scratchpad'):
 *   [0..191]   C, projective accumulator
 *   [192..383] P, projective
 *   [384..575] Q, projective
 *   [576..767] P+Q, projective
 *   [768..831] a (left-aligned 384-bit)
 *   [832..895] b (left-aligned 384-bit)
 *
 * clobbered registers: x2, x3, x5, x10..x12, x22..x30, w0..w31
 */
.globl double_scalar_shamir
double_scalar_shamir:
  bn.xor    w31, w31, w31

  la        x26, scratchpad

  /* load p (modulus) into [w13,w12] */
  li        x2, 12
  la        x3, p384_p
  bn.lid    x2++, 0(x3)
  bn.lid    x2++, 32(x3)

  /* dmem pointer to domain parameter b (used by proj_add) */
  la        x28, p384_b

  /* left-align scalar a (scalar_d) into scratchpad[768] */
  la        x10, scalar_d
  li        x2, 0
  bn.lid    x2++, 0(x10)
  bn.lid    x2++, 32(x10)
  bn.rshi   w1, w1, w0 >> 128
  bn.rshi   w0, w0, w31 >> 128
  li        x2, 0
  bn.sid    x2++, 768(x26)
  bn.sid    x2++, 800(x26)

  /* left-align scalar b (scalar_u) into scratchpad[832] */
  la        x10, scalar_u
  li        x2, 2
  bn.lid    x2++, 0(x10)
  bn.lid    x2++, 32(x10)
  bn.rshi   w3, w3, w2 >> 128
  bn.rshi   w2, w2, w31 >> 128
  li        x2, 2
  bn.sid    x2++, 832(x26)
  bn.sid    x2++, 864(x26)

  /* init accumulator C = (0, 1, 0) at scratchpad[0] */
  bn.xor    w25, w25, w25
  bn.xor    w26, w26, w26
  bn.addi   w27, w31, 1
  bn.xor    w28, w28, w28
  bn.xor    w29, w29, w29
  bn.xor    w30, w30, w30
  la        x12, scratchpad
  jal       x1, store_proj

  /* P -> scratchpad[192] */
  la        x10, px
  la        x11, py
  jal       x1, store_aff_proj

  /* Q -> scratchpad[384] */
  la        x10, qx
  la        x11, qy
  jal       x1, store_aff_proj

  /* regfile pointers for the Barrett routines */
  li        x22, 10
  li        x23, 11
  li        x24, 16
  li        x25, 17

  /* precompute P+Q -> scratchpad[576] (x12 currently points there) */
  la        x26, scratchpad
  addi      x27, x26, 384
  addi      x26, x26, 192
  jal       x1, proj_add_p384
  jal       x1, store_proj

  la        x26, scratchpad

  /* Shamir double-and-add, MSB to LSB over 384 bits */
  loopi     384, 35

    /* load a, b from scratchpad */
    li        x2, 0
    bn.lid    x2++, 768(x26)
    bn.lid    x2++, 800(x26)
    bn.lid    x2++, 832(x26)
    bn.lid    x2++, 864(x26)

    /* a <<= 1, capture MSB in x3 */
    bn.add    w0, w0, w0
    bn.addc   w1, w1, w1
    csrrs     x3, FG0, x0
    andi      x3, x3, 1

    /* b <<= 1, capture MSB in x4 */
    bn.add    w2, w2, w2
    bn.addc   w3, w3, w3
    csrrs     x4, FG0, x0
    andi      x4, x4, 1
    li        x2, 0

    /* write back shifted scalars */
    bn.sid    x2++, 768(x26)
    bn.sid    x2++, 800(x26)
    bn.sid    x2++, 832(x26)
    bn.sid    x2++, 864(x26)

    /* x5 = a[i] | b[i] */
    or        x5, x4, x3

    /* always double: two input pointers point to C */
    add       x27, x26, x0

    /* no add when both bits are zero */
    beq       x5, x0, ds_end_loop

    /* C = 2*C */
    jal       x1, proj_add_p384
    addi      x12, x26, 0
    jal       x1, store_proj

    /* select addend */
    bne       x3, x0, ds_u1_set
    /* only b[i]: add Q */
    addi      x27, x26, 384
    jal       x0, ds_end_loop

  ds_u1_set:
    /* only a[i]: add P */
    bne       x4, x0, ds_both
    add       x27, x26, 192
    jal       x0, ds_end_loop

  ds_both:
    /* a[i] and b[i]: add P+Q */
    addi      x27, x26, 576

  ds_end_loop:
    /* add selected point (or double C when x5 == 0) */
    jal       x1, proj_add_p384
    addi      x12, x26, 0
    jal       x1, store_proj
    nop

  /* convert C back to affine */
  li        x2, 12
  la        x3, p384_p
  bn.lid    x2++, 0(x3)
  bn.lid    x2++, 32(x3)

  /* Solinas constant for p: w14 = 2^256 - p[255:0] */
  bn.sub    w14, w31, w12

  /* z^-1 mod p; input [w30,w29] = z */
  jal       x1, mod_inv_n_p384
  bn.mov    w8, w16
  bn.mov    w9, w17

  /* x_a = x * z^-1 mod p */
  bn.mov    w10, w25
  bn.mov    w11, w26
  jal       x1, p384_mulmod_p
  bn.mov    w25, w16
  bn.mov    w26, w17

  /* y_a = y * z^-1 mod p */
  bn.mov    w10, w27
  bn.mov    w11, w28
  bn.mov    w16, w8
  bn.mov    w17, w9
  jal       x1, p384_mulmod_p
  bn.mov    w27, w16
  bn.mov    w28, w17

  /* store affine result */
  li        x2, 25
  la        x3, rx
  bn.sid    x2++, 0(x3)
  bn.sid    x2, 32(x3)
  li        x2, 27
  la        x3, ry
  bn.sid    x2++, 0(x3)
  bn.sid    x2, 32(x3)

  /* signal success (R = O is reported as (0,0) with ok = 1) */
  li        x2, 1
  la        x3, ok
  sw        x2, 0(x3)

  ret
