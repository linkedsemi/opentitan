/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/* P-521 field arithmetic.
 * p = 2^521 - 1 (Mersenne prime).
 * Values stored in 3 WDRs: [w2, w1, w0] = bits 512-520, 256-511, 0-255.
 * Upper 247 bits of w2 are always zero.
 */

.text
.globl p521_add_mod_p
.globl p521_sub_mod_p
.globl p521_mulmod_p
.globl p521_load_p
.globl mul256

/* Modulus p = 2^521 - 1 in WDRs.
 * Callers must set up:
 *   w11 = 0xFF...FF (lower 256 bits of p)
 *   w12 = 0xFF...FF (upper 256 bits of p)
 *   w13 = 0x1FF     (highest 9 bits of p)
 */

/**
 * 256x256 bit multiplication using bn.mulqacc.
 * Inputs: w30, w25
 * Output: [w27, w26]
 * Clobbers: w26, w27
 */
mul256:
  bn.mulqacc.z          w30.0, w25.0,  0
  bn.mulqacc            w30.1, w25.0, 64
  bn.mulqacc.so  w26.L, w30.0, w25.1, 64
  bn.mulqacc            w30.2, w25.0,  0
  bn.mulqacc            w30.1, w25.1,  0
  bn.mulqacc            w30.0, w25.2,  0
  bn.mulqacc            w30.3, w25.0, 64
  bn.mulqacc            w30.2, w25.1, 64
  bn.mulqacc            w30.1, w25.2, 64
  bn.mulqacc.so  w26.U, w30.0, w25.3, 64
  bn.mulqacc            w30.3, w25.1,  0
  bn.mulqacc            w30.2, w25.2,  0
  bn.mulqacc            w30.1, w25.3,  0
  bn.mulqacc            w30.3, w25.2, 64
  bn.mulqacc.so  w27.L, w30.2, w25.3, 64
  bn.mulqacc.so  w27.U, w30.3, w25.3,  0
  ret

/**
 * Field addition mod p.
 * [w5,w4,w3] = ([w2,w1,w0] + [w5,w4,w3]) mod p
 * Clobbers: w6-w8
 */
p521_add_mod_p:
  bn.add   w3, w3, w0
  bn.addc  w4, w4, w1
  bn.addc  w5, w5, w2

  /* Check if result >= p by computing result - p */
  bn.sub   w6, w3, w11
  bn.subb  w7, w4, w12
  bn.subb  w8, w5, w13

  /* bn.sub C=1 means borrow (result < p), use original result.
     bn.sub C=0 means no borrow (result >= p), use result - p. */
  bn.sel   w3, w3, w6, FG0.C
  bn.sel   w4, w4, w7, FG0.C
  bn.sel   w5, w5, w8, FG0.C

  /* Mask high limb to 9 bits (defensive, result should already fit) */
  bn.addi  w6, w31, 0x1FF
  bn.and   w5, w5, w6

  /* Copy result to w0,w1,w2 for _store_coord */
  bn.mov   w0, w3
  bn.mov   w1, w4
  bn.mov   w2, w5
  ret

/**
 * Field subtraction mod p.
 * [w5,w4,w3] = ([w2,w1,w0] - [w5,w4,w3]) mod p
 * Clobbers: w6-w8, x3
 */
p521_sub_mod_p:
  bn.sub   w3, w0, w3
  bn.subb  w4, w1, w4
  bn.subb  w5, w2, w5

  /* Save FG0.C (borrow flag) before bn.subi overwrites it.
     FG0 CSR 0x7C0 layout: Z(bit3) L(bit2) M(bit1) C(bit0) */
  csrrs    x3, 0x7C0, x0
  andi     x3, x3, 1

  /* When borrow occurred (C=1), result = A - B + 2^521.
     We want (A - B) mod p = (A - B + 2^521 - 1) mod p = result - 1.
     Compute result - 1 for conditional use. */
  bn.subi  w6, w3, 1
  bn.subb  w7, w4, w31
  bn.subb  w8, w5, w31

  /* x3 = FG0.C from bn.subb above.
     C=1: borrow occurred (A < B), use result-1 in w6-w8.
     C=0: no borrow (A >= B), use original result in w3-w5. */
  bne      x3, x0, _sub_borrow
  bn.mov   w6, w3
  bn.mov   w7, w4
  bn.mov   w8, w5
_sub_borrow:

  bn.mov   w3, w6
  bn.mov   w4, w7
  bn.mov   w5, w8

  /* Mask high limb to 9 bits (P-521 field elements fit in 521 bits) */
  bn.addi  w6, w31, 0x1FF
  bn.and   w5, w5, w6

  /* Copy result to w0,w1,w2 for _store_coord */
  bn.mov   w0, w3
  bn.mov   w1, w4
  bn.mov   w2, w5
  ret

/**
 * Accumulate [w27,w26] into 5-WDR accumulator at offset K.
 * K=0: add to [w7,w6]    (bits 0-511)
 * K=1: add to [w8,w7]    (bits 256-767)
 * K=2: add to [w9,w8]    (bits 512-1023)
 * K=3: add to [w10,w9]   (bits 768-1279)
 * Clobbers: flags
 */
_add_acc_0:
  bn.add   w6, w6, w26
  bn.addc  w7, w7, w27
  bn.addc  w8, w8, w31
  bn.addc  w9, w9, w31
  bn.addc  w10, w10, w31
  ret

_add_acc_1:
  bn.add   w7, w7, w26
  bn.addc  w8, w8, w27
  bn.addc  w9, w9, w31
  bn.addc  w10, w10, w31
  ret

_add_acc_2:
  bn.add   w8, w8, w26
  bn.addc  w9, w9, w27
  bn.addc  w10, w10, w31
  ret

_add_acc_3:
  bn.add   w9, w9, w26
  bn.addc  w10, w10, w27
  ret

/**
 * Field multiplication mod p using Mersenne reduction.
 * [w5,w4,w3] = ([w2,w1,w0] * [w5,w4,w3]) mod p
 *
 * Algorithm:
 * 1. Compute 9 partial products using mul256.
 * 2. Accumulate into 5-WDR product [w10,w9,w8,w7,w6].
 * 3. Mersenne reduce: C = C_low + C_high mod p.
 *
 * Clobbers: w6-w10, w14, w15, w16-w21, w25-w30
 */
p521_mulmod_p:
  /* Save return address (nested jal x1 calls will overwrite it). */
  addi     x4, x1, 0

  /* Save operand B (we'll overwrite w3-w5).
   * Use w28/w29 instead of w15/w16 so callers can safely
   * keep live values in w15-w17 across p521_mulmod_p. */
  bn.mov   w14, w3
  bn.mov   w28, w4
  bn.mov   w29, w5

  /* Zero accumulator [w10,w9,w8,w7,w6]. */
  bn.mov   w6, w31
  bn.mov   w7, w31
  bn.mov   w8, w31
  bn.mov   w9, w31
  bn.mov   w10, w31

  /* A0 * B0 -> acc offset 0 */
  bn.mov   w30, w0
  bn.mov   w25, w14
  jal      x1, mul256
  jal      x1, _add_acc_0

  /* A0 * B1 -> acc offset 1 */
  bn.mov   w30, w0
  bn.mov   w25, w28
  jal      x1, mul256
  jal      x1, _add_acc_1

  /* A1 * B0 -> acc offset 1 */
  bn.mov   w30, w1
  bn.mov   w25, w14
  jal      x1, mul256
  jal      x1, _add_acc_1

  /* A1 * B1 -> acc offset 2 */
  bn.mov   w30, w1
  bn.mov   w25, w28
  jal      x1, mul256
  jal      x1, _add_acc_2

  /* A0 * B2 -> acc offset 2 */
  bn.mov   w30, w0
  bn.mov   w25, w29
  jal      x1, mul256
  jal      x1, _add_acc_2

  /* A2 * B0 -> acc offset 2 */
  bn.mov   w30, w2
  bn.mov   w25, w14
  jal      x1, mul256
  jal      x1, _add_acc_2

  /* A1 * B2 -> acc offset 3 */
  bn.mov   w30, w1
  bn.mov   w25, w29
  jal      x1, mul256
  jal      x1, _add_acc_3

  /* A2 * B1 -> acc offset 3 */
  bn.mov   w30, w2
  bn.mov   w25, w28
  jal      x1, mul256
  jal      x1, _add_acc_3

  /* A2 * B2 -> acc offset 4 (w10 only) */
  bn.mov   w30, w2
  bn.mov   w25, w29
  jal      x1, mul256
  bn.add   w10, w10, w26

  /* === Mersenne reduction === */
  /* C_high = product >> 521 */
  /* C_high[0:255] = {w9, w8} >> 9 */
  bn.rshi  w19, w9, w8 >> 9
  /* C_high[256:511] = {w10, w9} >> 9 */
  bn.rshi  w20, w10, w9 >> 9
  /* C_high[512:520] = w10 >> 9 */
  bn.rshi  w21, w31, w10 >> 9

  /* C_low = product & (2^521 - 1) = [w8[0:8], w7, w6] */
  bn.mov   w26, w6
  bn.mov   w27, w7
  bn.addi  w28, w31, 0x1FF
  bn.and   w18, w8, w28

  /* S = C_low + C_high */
  bn.add   w3, w26, w19
  bn.addc  w4, w27, w20
  bn.addc  w5, w18, w21

  /* S - p */
  bn.sub   w6, w3, w11
  bn.subb  w7, w4, w12
  bn.subb  w8, w5, w13

  /* bn.sub C=1 means borrow (S < p), use S.
     bn.sub C=0 means no borrow (S >= p), use S - p. */
  bn.sel   w3, w3, w6, FG0.C
  bn.sel   w4, w4, w7, FG0.C
  bn.sel   w5, w5, w8, FG0.C

  /* Mask high limb to 9 bits (P-521 field elements fit in 521 bits) */
  bn.addi  w6, w31, 0x1FF
  bn.and   w5, w5, w6

  /* Copy result to w0,w1,w2 for _store_coord */
  bn.mov   w0, w3
  bn.mov   w1, w4
  bn.mov   w2, w5

  /* Restore return address. */
  addi     x1, x4, 0
  ret

/**
 * Load modulus p into w11, w12, w13.
 * Clobbers: x2, x3.
 */
.globl p521_load_p
p521_load_p:
  li    x2, 11
  la    x3, p521_p
  bn.lid x2++, 0(x3)
  bn.lid x2++, 32(x3)
  bn.lid x2, 64(x3)
  ret

/* P-521 curve parameters (3 WDRs each, little-endian).
 * Each parameter: WDR0=bits 0-255, WDR1=bits 256-511, WDR2=bits 512-520.
 * Placed in .data so they are loaded into bus-visible DMEM.
 */
.section .data
.balign 32

.globl p521_p
p521_p:
  .word 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff
  .word 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff
  .word 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff
  .word 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff
  .word 0x000001ff, 0x00000000, 0x00000000, 0x00000000
  .word 0x00000000, 0x00000000, 0x00000000, 0x00000000

.globl p521_gx
p521_gx:
  .word 0xc2e5bd66, 0xf97e7e31, 0x856a429b, 0x3348b3c1
  .word 0xa2ffa8de, 0xfe1dc127, 0xefe75928, 0xa14b5e77
  .word 0x6b4d3dba, 0xf828af60, 0x053fb521, 0x9c648139
  .word 0x2395b442, 0x9e3ecb66, 0x0404e9cd, 0x858e06b7
  .word 0x000000c6, 0x00000000, 0x00000000, 0x00000000
  .word 0x00000000, 0x00000000, 0x00000000, 0x00000000

.globl p521_gy
p521_gy:
  .word 0x9fd16650, 0x88be9476, 0xa272c240, 0x353c7086
  .word 0x3fad0761, 0xc550b901, 0x5ef42640, 0x97ee7299
  .word 0x273e662c, 0x17afbd17, 0x579b4468, 0x98f54449
  .word 0x2c7d1bd9, 0x5c8a5fb4, 0x9a3bc004, 0x39296a78
  .word 0x00000118, 0x00000000, 0x00000000, 0x00000000
  .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
