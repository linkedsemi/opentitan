/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Minimal reproduction: loopi with jal inside the loop body.
 * Expected: Python ISS passes, real OTBN hardware fails with
 * ERR_BITS = 0x10 (ILLEGAL_INSN).
 *
 * Mode: 0x100 = test_loop_jal
 * DMEM: mode @ 0x000, result @ 0x004
 */

.equ MODE_TEST_LOOP_JAL, 0x100

.section .text.start
.globl start
start:
  la    x2, mode
  lw    x2, 0(x2)
  addi  x3, x0, MODE_TEST_LOOP_JAL
  beq   x2, x3, do_test
  unimp

do_test:
  la    x5, result
  lw    x6, 0(x5)

  /* loopi 3, 2  -> 3 iterations, body size = 2 instructions */
  /* Body contains jal -> ILLEGAL on real OTBN hardware */
  loopi  3, 2
    addi  x6, x6, 1
    jal   x1, _dummy_helper

  sw    x6, 0(x5)
  ecall

_dummy_helper:
  ret

.data
.balign 4
.globl mode
mode:
  .zero 4

.balign 4
.globl result
result:
  .zero 4
