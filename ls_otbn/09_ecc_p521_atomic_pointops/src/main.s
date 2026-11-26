/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * P-521 ECC atomic operations.
 *
 * OTBN firmware exposes only primitive field/point operations.
 * The Montgomery ladder and Jacobian->affine conversion are done in C.
 *
 * Modes:
 *   0x100 = FIELD_ADD:  R = (A + B) mod p
 *   0x101 = FIELD_SUB:  R = (A - B) mod p
 *   0x102 = FIELD_MUL:  R = (A * B) mod p
 *   0x200 = POINT_DBL:  R = 2 * P
 *   0x201 = POINT_ADD:  R = P + Q
 *
 * DMEM layout:
 *   mode    @ 0x000   (4 bytes)
 *   pad     @ 0x004   (28 bytes, align to 32)
 *   P       @ 0x020   (288 bytes) - input point P or field operand A
 *   Q       @ 0x140   (288 bytes) - input point Q or field operand B
 *   R       @ 0x260   (288 bytes) - result
 *   scratch @ 0x380   (1728 bytes, must fit proj_add max offset 1536)
 */

.equ MODE_FIELD_ADD, 0x100
.equ MODE_FIELD_SUB, 0x101
.equ MODE_FIELD_MUL, 0x102
.equ MODE_POINT_DBL, 0x200
.equ MODE_POINT_ADD, 0x201

.globl MODE_FIELD_ADD
.globl MODE_FIELD_SUB
.globl MODE_FIELD_MUL
.globl MODE_POINT_DBL
.globl MODE_POINT_ADD

.section .text.start
.globl start
start:
  la    x2, mode
  lw    x2, 0(x2)

  addi  x3, x0, MODE_FIELD_ADD
  beq   x2, x3, do_field_add

  addi  x3, x0, MODE_FIELD_SUB
  beq   x2, x3, do_field_sub

  addi  x3, x0, MODE_FIELD_MUL
  beq   x2, x3, do_field_mul

  addi  x3, x0, MODE_POINT_DBL
  beq   x2, x3, do_point_dbl

  addi  x3, x0, MODE_POINT_ADD
  beq   x2, x3, do_point_add

  /* Invalid mode */
  unimp

/* -------------------------------------------------------------------------- */
/* Field operations: A @ P (96 bytes), B @ Q (96 bytes), result @ R (96 bytes) */
/* -------------------------------------------------------------------------- */

do_field_add:
  bn.xor  w31, w31, w31
  jal     x1, p521_load_p

  /* Load A from P into w0,w1,w2 */
  la      x3, P
  li      x2, 0
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* Load B from Q into w3,w4,w5 */
  la      x3, Q
  li      x2, 3
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* C = A + B mod p */
  jal     x1, p521_add_mod_p

  /* Store result from w0,w1,w2 to R */
  la      x3, R
  li      x2, 0
  bn.sid  x2++, 0(x3)
  bn.sid  x2++, 32(x3)
  bn.sid  x2, 64(x3)

  ecall

do_field_sub:
  bn.xor  w31, w31, w31
  jal     x1, p521_load_p

  /* Load A from P into w0,w1,w2 */
  la      x3, P
  li      x2, 0
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* Load B from Q into w3,w4,w5 */
  la      x3, Q
  li      x2, 3
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* C = A - B mod p */
  jal     x1, p521_sub_mod_p

  /* Store result from w0,w1,w2 to R */
  la      x3, R
  li      x2, 0
  bn.sid  x2++, 0(x3)
  bn.sid  x2++, 32(x3)
  bn.sid  x2, 64(x3)

  ecall

do_field_mul:
  bn.xor  w31, w31, w31
  jal     x1, p521_load_p

  /* Load A from P into w0,w1,w2 */
  la      x3, P
  li      x2, 0
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* Load B from Q into w3,w4,w5 */
  la      x3, Q
  li      x2, 3
  bn.lid  x2++, 0(x3)
  bn.lid  x2++, 32(x3)
  bn.lid  x2, 64(x3)

  /* C = A * B mod p */
  jal     x1, p521_mulmod_p

  /* Store result from w0,w1,w2 to R */
  la      x3, R
  li      x2, 0
  bn.sid  x2++, 0(x3)
  bn.sid  x2++, 32(x3)
  bn.sid  x2, 64(x3)

  ecall

/* -------------------------------------------------------------------------- */
/* Point operations                                                           */
/* -------------------------------------------------------------------------- */

do_point_dbl:
  bn.xor  w31, w31, w31
  jal     x1, p521_load_p

  la      x26, P
  la      x28, R
  la      x30, scratch
  jal     x1, proj_dbl_p521
  ecall

do_point_add:
  bn.xor  w31, w31, w31
  jal     x1, p521_load_p

  la      x26, P
  la      x27, Q
  la      x28, R
  la      x30, scratch
  jal     x1, proj_add_p521
  ecall

/* -------------------------------------------------------------------------- */
/* DMEM layout                                                                */
/* -------------------------------------------------------------------------- */

.data
.balign 4
.globl mode
mode:
  .zero 4

.balign 32
.globl P
P:
  .zero 288

.balign 32
.globl Q
Q:
  .zero 288

.balign 32
.globl R
R:
  .zero 288

.balign 32
scratch:
  .zero 1728
