/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */
/*
 *   SM2 generic double scalar multiplication: R = a*P + b*Q.
 *
 *   Shamir's trick in a single 256-bit loop with P+Q precomputed once.
 *   VARIABLE TIME w.r.t. the scalars; only for PUBLIC scalars.
 *   Result in dmem[rx], dmem[ry]; infinity reported as (0,0) with ok = 1.
 */

 .section .text

/**
 * Set up the SM2 coordinate field: MOD <= p, w29 <= p, w28 <= u_p, w27 <= b.
 * clobbers x2, x3, w27, w28, w29
 */
ds_setup_sm2:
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
 * SM2 generic double scalar multiplication.
 *
 * Inputs: scalar_d = a, scalar_u = b (256-bit); P = (x,y), Q=(point_q_x,
 * point_q_y) affine. Output: rx, ry.
 *
 * clobbered registers: x2, x3, x4, x5, x6, x7, x20, w0..w30
 */
.globl double_scalar_shamir
double_scalar_shamir:
  bn.xor    w31, w31, w31

  /* field setup */
  jal       x1, ds_setup_sm2

  /* P affine -> projective (x, y, 1) in w8..w10 */
  li        x2, 8
  la        x3, x
  bn.lid    x2++, 0(x3)
  la        x3, y
  bn.lid    x2, 0(x3)
  bn.addi   w10, w31, 1
  la        x6, ds_sp
  li        x2, 8
  bn.sid    x2++, 0(x6)
  bn.sid    x2++, 32(x6)
  bn.sid    x2, 64(x6)

  /* Q affine -> projective (x, y, 1) in w11..w13 */
  li        x2, 11
  la        x3, point_q_x
  bn.lid    x2++, 0(x3)
  la        x3, point_q_y
  bn.lid    x2, 0(x3)
  bn.addi   w13, w31, 1
  la        x6, ds_sp
  addi      x6, x6, 96
  li        x2, 11
  bn.sid    x2++, 0(x6)
  bn.sid    x2++, 32(x6)
  bn.sid    x2, 64(x6)

  /* P+Q -> w11..w13 ; store at ds_sp+192 */
  jal       x1, proj_add
  la        x6, ds_sp
  addi      x6, x6, 192
  li        x2, 11
  bn.sid    x2++, 0(x6)
  bn.sid    x2++, 32(x6)
  bn.sid    x2, 64(x6)

  /* accumulator C = (0, 1, 0) */
  bn.mov    w8, w31
  bn.addi   w9, w31, 1
  bn.mov    w10, w31

  /* scalars: w0 = a, w2 = b */
  li        x2, 0
  la        x3, scalar_d
  bn.lid    x2, 0(x3)
  li        x2, 2
  la        x3, scalar_u
  bn.lid    x2, 0(x3)

  la        x20, ds_sp
  li        x7, 256

ds_loop:
  bn.add    w0, w0, w0
  csrrs     x3, FG0, x0
  andi      x3, x3, 1

  bn.add    w2, w2, w2
  csrrs     x4, FG0, x0
  andi      x4, x4, 1

  /* C = 2C */
  bn.mov    w11, w8
  bn.mov    w12, w9
  bn.mov    w13, w10
  jal       x1, proj_add
  bn.mov    w8, w11
  bn.mov    w9, w12
  bn.mov    w10, w13

  or        x5, x4, x3
  beq       x5, x0, ds_skip

  /* addend: P=0, Q=96, P+Q=192 */
  li        x6, 0
  beq       x3, x0, ds_chk_b
  beq       x4, x0, ds_go
  li        x6, 192
  jal       x0, ds_go
ds_chk_b:
  li        x6, 96
ds_go:
  add       x6, x20, x6
  li        x2, 11
  bn.lid    x2++, 0(x6)
  bn.lid    x2++, 32(x6)
  bn.lid    x2, 64(x6)
  jal       x1, proj_add
  bn.mov    w8, w11
  bn.mov    w9, w12
  bn.mov    w10, w13

ds_skip:
  addi      x7, x7, -1
  bne       x7, x0, ds_loop

  /* affine conversion */
  jal       x1, ds_setup_sm2
  jal       x1, proj_to_affine       /* w11 = x_a, w12 = y_a */

  li        x2, 11
  la        x3, rx
  bn.sid    x2, 0(x3)
  li        x2, 12
  la        x3, ry
  bn.sid    x2, 0(x3)

  li        x2, 1
  la        x3, ok
  sw        x2, 0(x3)

  ret
