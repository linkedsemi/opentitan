/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Standalone elliptic curve P-384 ECDH shared key generation test
 *
 * Uses OTBN ECC P-384 lib to perform a scalar multiplication with a valid
 * example curve point and an example scalar. Both scalar and coordinates of
 * the curve point are contained in the .data section below.
 * The x coordinate of the resulting curve point is masked arithmetically
 * with a random value. As the x coorodinate represents the actual
 * shared key, the x coordinate and its mask are then converted from an
 * arithmetic to a boolean masking scheme.
 *
 * The result of boolean unmasking is then compared with the expected shared
 * key value.
 */

.global p384_ecdh_shared_key

p384_ecdh_shared_key:
  /* init all-zero register */
  bn.xor    w31, w31, w31

  /* fill gpp registers with pointers to relevant variables */
  /*la        x17, k0
  la        x19, k1
  la        x20, x
  la        x21, y
  */
  /* load d0 to k0 */
  la      x20, d0
  li      x2,  1
  bn.lid  x2++, 0(x20)
  bn.lid  x2++, 32(x20)     

  la      x20, k0
  li      x2,  1
  bn.sid  x2++, 0(x20)
  bn.sid  x2++, 32(x20)
  
  la      x20, k1
  li      x2,  31
  bn.sid  x2,  0(x20)
  bn.sid  x2,  32(x20)

  /* call scalar point multiplication routine in P-384 lib */
  jal       x1, p384_scalar_mult
  
  # /* load result to WDRs for unmasking and comparison with reference
  #    [w12,w11] <= dmem[p1_x] = x_m
  #    [w19,w18] <= dmem[p1_y] = m */
  li        x2, 11
  la        x3, x
  bn.lid    x2++, 0(x3)
  bn.lid    x2++, 32(x3)
  li        x2, 18
  la        x3, y
  bn.lid    x2++, 0(x3)
  bn.lid    x2, 32(x3)

  # /* Load domain parameter.
  #    [w14,w13] = dmem[p384_p] */
  li        x2, 13
  la        x4, p384_p
  bn.lid    x2++, 0(x4)
  bn.lid    x2++, 32(x4)

  # /* Arithmetic to boolean conversion */
  jal     x1, p384_arithmetic_to_boolean_mod

  # /* Boolean unmasking of result value
  #    [w21,w20] <= [w21,w20] ^ [w19,w18] */
  bn.xor    w0, w20, w18
  bn.xor    w1, w21, w19

  li        x2, 0
  la        x3, x
  bn.sid    x2++, 0(x3)
  bn.sid    x2++, 32(x3)

  li        x2, 31
  la        x3, y
  bn.sid    x2,  0(x3)
  bn.sid    x2, 32(x3)

  ecall

/* variables and scratchpad memory */
.section .bss
/* 1st private key share d0 */
.globl d0
.weak d0
d0:
  .zero 64

/* 2nd private key share d1 */
.globl d1
.weak d1
d1:
  .zero 64

  /* 1st scalar share d0 */
.globl k0
.weak k0
k0:
  .zero 64

/* 2nd scalar share d1 */
.globl k1
.weak k1
k1:
  .zero 64


/* public key x-coordinate */
.globl x
.weak x
x:
  .zero 64

/* public key y-coordinate */
.globl y
.weak y
y:
  .zero 64
