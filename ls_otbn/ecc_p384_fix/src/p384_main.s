/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Elliptic curve P-384 ECDSA
 *
 * Uses OTBN ECC P-384 lib to perform an ECDSA operations.
 */


.equ MODE_KEYGEN, 0x3d4
.equ MODE_SIGN, 0x15b
.equ MODE_VERIFY, 0x727
.equ MODE_SHARED_KEY, 0x5ec
# .equ MODE_VERIFY_KEY_VALIED, 0x5CC

.globl MODE_KEYGEN
.globl MODE_SIGN
.globl MODE_VERIFY
.globl MODE_SHARED_KEY
# .globl MODE_VERIFY_KEY_VALIED

.section .text.start
.globl start
start:
  /* Read mode, then tail-call either p384_ecdsa_sign or p384_ecdsa_verify */
  la    x2, mode
  lw    x2, 0(x2)

  addi  x3, x0, MODE_KEYGEN
  beq   x2, x3, p384_ecdsa_generate_k

  addi  x3, x0, MODE_SIGN
  beq   x2, x3, p384_ecdsa_sign

  addi  x3, x0, MODE_VERIFY
  beq   x2, x3, p384_ecdsa_verify

  addi  x3, x0, MODE_SHARED_KEY
  beq   x2, x3, p384_ecdh_shared_key

  /* There is not enough space to accommodate the new code. */
  # addi  x3, x0, MODE_VERIFY_KEY_VALIED
  # beq   x2, x3, p384_curve_point_valid_test

  /* Mode is neither 1 (= sign) nor 2 (= verify). Fail. */
  unimp

.text
keypair_random:
  /* Generate secret key d in shares.
       dmem[d0] <= d0
       dmem[d1] <= d1 */
  jal       x1, p384_generate_random_key

  /* Generate public key d*G.
       dmem[x] <= (d*G).x
       dmem[y] <= (d*G).y */
  jal       x1, p384_base_mult

  ret

p384_ecdsa_sign:
  /* Generate a fresh random scalar for signing.
       dmem[k0] <= first share of k
       dmem[k1] <= second share of k */
  jal      x1, p384_generate_k

  jal      x1, p384_sign

  ecall

p384_ecdsa_verify:
  jal      x1, p384_verify

  ecall

p384_ecdsa_generate_k:
  jal      x1, keypair_random

  ecall


# p384_curve_point_valid_test:
#   /* Init all-zero register. */
#   bn.xor    w31, w31, w31

#   jal       x1, p384_curve_point_valid

#   ecall





/* Freely available DMEM space. */
.data
/* Operation mode (1 = sign; 2 = verify) */
.globl mode
.balign 4
mode:
  .zero 4

/* All constants below must be 256b-aligned. */
/* private key d0 */
.globl d0
.balign 64
d0:
  .zero 64

/* private key d1 */
.globl d1
.balign 64
d1:
  .zero 64
  
# .globl mode
# .balign 4
# mode:
#   .word 0x000005ec

# /* private key d0 */
# .globl d0
# .balign 64
# d0:
#   .word 0x938e1b1c
#   .word 0x7b757138
#   .word 0x5e9abeda
#   .word 0x2fe02618
#   .word 0x9ed51719
#   .word 0x20b2a6ee
#   .word 0x32812e20
#   .word 0x238c1274
#   .word 0x09080706
#   .word 0x0d0c0b0a
#   .word 0x11100f0e
#   .word 0x15141312
#   .zero 16

# /* private key d1 */
# .globl d1
# .balign 64
# d1:
#   .zero 64

# /* public key x-coordinate */
# .globl x
# .balign 64
# x:
#   .word 0xe0d12040
#   .word 0x6273950e
#   .word 0x99825a6c
#   .word 0x965a31bf
#   .word 0x7fb89b47
#   .word 0x3bb4db16
#   .word 0xea5c46d2
#   .word 0x73624e85
#   .word 0x464fd4d1
#   .word 0x6b71f862
#   .word 0xb84007df
#   .word 0x8e79b1e1
#   .zero 16

# /* public key y-coordinate */
# .globl y
# .balign 64
# y:
#   .word 0xa01f1993
#   .word 0x8fbfabcb
#   .word 0x81a330e8
#   .word 0x66858075
#   .word 0x2091f67f
#   .word 0xacaa2f9e
#   .word 0x1d152c1c
#   .word 0xe2088088
#   .word 0x7314f352
#   .word 0x6ae53c22
#   .word 0x40921fb0
#   .word 0xc58d25fe
#   .zero 16


/* random scalar k0*/
.global k0
.balign 64
k0:
  .zero 64

/* random scalar k1*/
.globl k1
.balign 64
k1:
  .zero 64

/* randomness for blinding */
.globl rnd
.balign 64
rnd:
  .zero 64

/* message digest */
.globl msg
.balign 64
msg:
  .zero 64

/* signature R */
.globl r
.balign 64
r:
  .zero 64

/* signature S */
.globl s
.balign 64
s:
  .zero 64

/* public key x-coordinate */
.globl x
.balign 64
x:
  .zero 64

/* public key y-coordinate */
.globl y
.balign 64
y:
  .zero 64

/* verification result x_r (aka x_1) */
.globl x_r
.balign 64
x_r:
  .zero 64
