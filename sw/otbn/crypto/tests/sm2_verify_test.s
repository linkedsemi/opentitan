/* Copyright lowRISC contributors. */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Standalone elliptic curve P-256 ECDSA signature verification test
 *
 * Uses OTBN ECC P-256 lib to perform an ECDSA signature verification.
 * Coordinates of the public key, the message digest and R and S of the
 * signature are provided in the .data section below.
 *
 * The signature verification was successful if the return value in x_r and R
 * are identical.
 */

.section .text.start

sm2_verify_test:

  /* call ECDSA signature verification subroutine in P-256 lib */
  jal      x1, sm2_verify

  /* load signature to wregs for comparison with reference */
  li        x2, 0
  la        x3, x_r
  bn.lid    x2, 0(x3)

  ecall


.data

.globl msg
.balign 32
msg:
  .word 0x00313131
  .word 0x00000000
  .word 0x00000000
  .word 0x00000000
  .word 0x00000000
  .word 0x00000000
  .word 0x00000000
  .word 0x00000000


/* signature R */
.globl r
.balign 32
r:
  .word 0xb55b10cf
  .word 0xa9ec6dd4
  .word 0x8f053307
  .word 0xdd542b3a
  .word 0x4757a53f
  .word 0x3bf8c110
  .word 0xaa201141
  .word 0xc68a1bf0


/* signature S */
.globl s
.balign 32
s:
  .word 0xa7d3498e
  .word 0xb5e64121
  .word 0x28c99741
  .word 0xe69a57ff
  .word 0x3a059cd3
  .word 0x2ba80623
  .word 0x35712c3d
  .word 0x97dca223


/* public key x-coordinate */
.globl x
.balign 32
x:
  .word 0x331A8308
  .word 0x7EB00BEF
  .word 0xBB2FF631
  .word 0xEF5DDEB0
  .word 0x273747D7
  .word 0xBA880429
  .word 0x4E9C91F7
  .word 0xB9C9A6E0

/* public key y-coordinate */
.globl y
.balign 32
y:
  .word 0x24620207
  .word 0x347B483E
  .word 0x4162F5AF
  .word 0x87C018FB
  .word 0x1872266C
  .word 0x6EADDDB8
  .word 0x993F3F5D
  .word 0x1A6994B8

/* signature verification result x_r */
.globl x_r
.balign 32
x_r:
  .zero 32
