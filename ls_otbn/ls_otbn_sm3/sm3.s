/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/* Public interface. */
.globl sm3

# util/otbn_build.py -o ls_otbn_sm3/ -a -v -n sm3_run ls_otbn_sm3/sm3.s
# hw/ip/otbn/dv/otbnsim/standalone.py  ls_otbn_sm3/sm3_run.elf  --dump-stats ls_otbn_sm3/out_state --dump-regs ls_otbn_sm3/out_regs --dump-dmem ls_otbn_sm3/out_dmem -v
.section .text.start
main:
  /* Load the number of message chunks.
       x30 <= dmem[num_msg_chunks] */
  # li     x30, 3
  la     x2, num_msg_chunks
  lw     x30, 0(x2)

  /* Run the sha256 process and update the state_v.
       dmem[state_iv] = sha256(dmem[state_v], dmem[msg..msg+x30*64] */
  la     x10, msg
  jal    x1, sm3

  ecall



/**
 * Processes several chunks of a message with SM3.
 *
 * Flags: Flags have no meaning beyond the scope of this subroutine.
 *
 * @param[in]          x10: dptr_msg, Pointer to padded message in DMEM (512 bits, 64 byte)
 * @param[in]          x30: n, Number of message chunks to process
 * @param[in]  dmem[state_v]: Initial hash state_v (256 bits)
 * @param[out] dmem[state_v]: Final hash state_v (256 bits)
 *
 * clobbered registers: x2, x3, x10 to x15, x21 to x23, w20 to w30
 * clobbered flag groups: FG0
 */
sm3:
  /* Init all-zero register. */
  bn.xor   w31, w31, w31

  /* Create a 32-bit mask (0xFFFFFFFF) */
  bn.not   w20, w31
  bn.rshi  w20, w31, w20 >> 224

  /* Load current hash state_iv to state_v*/
  li       x2, 30
  la       x3, state_iv
  bn.lid   x2, 0(x3)
  la       x3, state_v
  bn.sid   x2, 0(x3)
# w30 = state_v 

# w19 = bswap32_mask
  /* Process each message chunk */
  loop     x30, 22
    /* Initialize constant wide-register pointers */
    li       x21, 21
    li       x22, 22
    li       x23, 23
    /* Load byte-swap mask (0x000000ff repeated) */
    la       x2, bswap32_mask   /* la 是伪指令， 算两个step， lui,addi*/
    li       x3, 29
    bn.lid   x3, 0(x2)
    /* Load and byte-swap message chunk */
    bn.lid   x23, 0(x10++)
    jal      x1, bswap32_w23
    bn.movr  x21, x23

    bn.lid   x23, 0(x10++)
    jal      x1, bswap32_w23
    bn.movr  x22, x23
# 第一个 msg的512bit，分别在 w21 w22，4字节内大端对齐，总体小端对齐顺序不变。
    /* Process block */
    jal      x1, sm3_process_block
    # nop

    /* Store final hash state_v */
    li       x2, 30
    la       x3, state_v   /*temporary state*/
    bn.sid   x2, 0(x3)
    la       x4, state_iv  /*output state*/
    bn.sid   x2, 0(x4)
    nop
  ret

/* Byte-swap function (same as SHA256) */
bswap32_w23:
  bn.and   w24, w29, w23
  bn.and   w25, w29, w23 >> 8
  bn.and   w26, w29, w23 >> 16
  bn.and   w27, w29, w23 >> 24
  bn.or    w23, w25, w24 << 8
  bn.or    w23, w26, w23 << 8
  bn.or    w23, w27, w23 << 8
  ret

/**
 * SM3 block processing function
 *
 * Uses only instructions present in the SHA256 implementation
  *
 * @param[in]  x21: constant, 21
 * @param[in]  x22: constant, 22
 * @param[in]  w20: constant, 2^32 - 1
 * @param[in]  w21: Lower message chunk, M[7] || M[6] || ... || M[0]
 * @param[in]  w22: Upper message chunk, M[15] || M[14] || ... || M[8]
 * @param[in]  w30: H, current hash state_v
 * @param[in]  w31: all-zero
 * @param[out] w30: Final hash state_v (256 bits)
 *
 * clobbered registers: x11, x12, w21 to w28, w30
 * clobbered flag groups: FG0
 */
sm3_process_block:
  /* Store message chunk */
  la       x11, sm3_W
  bn.sid   x21, 0(x11++)
  bn.sid   x22, 0(x11++)
      
  /* Message expansion: W[16..67] */
  /* Outer loop: process 8 words per iteration (52/8 ≈ 6.5, so 7 iterations) */
  loopi    7, 33        /* 7 iterations of 8 words each (56 words total) */
    /* Inner loop: compute 8 new words (W[t] to W[t+7]) */
    loopi    8, 30       /* 8 words per inner loop */
 /* Extract W[t-3], W[t-13], W[t-9], W[t-16], W[t-6] from sliding window */
      
      /* w23 = W[t-16] (from w21) = W21 & 0xffff */
      bn.and   w23, w20, w21
      /* w24 = W[t-9] (from w21) = (w21 >> 224) & 0xffff = (32 * 7)为w21的低第个字，如idx = 16-9 = 7 */
      bn.rshi  w24, w31, w21  >> 224
      bn.and   w24, w20, w24
      
      /* w25 = W[t-3] (from w22)  = w[16-3] = w[13] = w[1][5] = W22[4字*idx5*bit8个]*/
      bn.rshi  w25, w31, w22 >> 160   /* (8-3)*32 = 160 -> xxxxx 256-160=96 */
      bn.and   w25, w20, w25
      
      /* w26 = W[t-13] (from w21) = W[3] */
      bn.rshi  w26, w31, w21  >> 96   /* (13-8)*32 = 160 -> 256-160=96 */
      bn.and   w26, w20, w26
      
      /* w27 = W[t-6] (from w22) = W10 = W[1][2].*/
      bn.rshi  w27, w31, w22 >> 64  /* (8-6)*32 = 64 -> 256-64=192 */
      bn.and   w27, w20, w27
      
      /* Compute ROTL15(W[t-3]) = (W[t-3] << 17) | (W[t-3] >> 15) */
      bn.rshi  w28, w25, w31 >> 241  /* High part: W[t-3] >> 15 */
      bn.rshi  w29, w31, w25 >> 17   /* Low part: W[t-3] << 17 */
      bn.or    w25, w28, w29         /* w25 = ROTL15(W[t-3]) */
      bn.and   w25, w20, w25

      /* Temp = W[t-16] ^ W[t-9] ^ ROTL15(W[t-3]) */
      bn.xor   w28, w23, w24
      bn.xor   w28, w28, w25
      
      /* Compute P1(Temp) */
      /* P1(X) = X ^ ROTL15(X) ^ ROTL23(X) */
      /* ROTL15(X) */
      bn.rshi  w29, w28, w31 >> 241   /* X >> 15 (32-15=17) */
      bn.rshi  w30, w31, w28 >> 17   /* X << 15 */
      bn.or    w29, w29, w30         /* w29 = ROTL15(X) */
      
      /* ROTL23(X) */
      bn.rshi  w30, w28, w31 >> 233    /* X >> 9 (32-23=9) */
      bn.rshi  w24, w31, w28 >> 9   /* X << 23 */
      bn.or    w24, w30, w24         /* w24 = ROTL23(X) */
      
      bn.xor   w28, w28, w29         /* X ^ ROTL15(X) */
      bn.xor   w28, w28, w24         /* P1(X) = X ^ ROTL15(X) ^ ROTL23(X) */
#p1 end 
      /* Compute ROTL7(W[t-13]) = (W[t-13] << 25) | (W[t-13] >> 7) */
      bn.rshi  w29, w26, w31 >> 249    /* High part: W[t-13] >> 7 */
      bn.rshi  w30, w31, w26 >> 25   /* Low part: W[t-13] << 25 */
      bn.or    w26, w29, w30         /* w26 = ROTL7(W[t-13]) */
      
      /* W[t] = P1(Temp) ^ ROTL25(W[t-13]) ^ W[t-6] */
      bn.xor   w28, w28, w26
      bn.xor   w23, w28, w27         /* w23 = W[t] */
      
      /* Update sliding window */
      /* Shift window left and add new word to end */
      # bn.rshi  w21, w21, w22 >> 32   /* Shift w21 left 32 bits, add MSB from w22 */
      # bn.rshi  w22, w22, w23 >> 32   /* Shift w22 left 32 bits, add new word */
      
      bn.rshi  w21, w22, w21 >> 32
      bn.rshi  w22, w23, w22 >> 32
    /* Store computed words (8 wor/ds)  Store W[j]  */
    bn.sid   x22, 0(x11)   /* Store w22 (which now contains 8 new words) */
    addi     x11, x11, 32  /* Move to next position in W */
# 这里计数52次，或者 7*8 = 56次跑完，最后4个字不用

# -------------------------------------------------------------------------------------------

# -----------------------------------------------------------------------------------
  /* Compute W'[0..63] = W[j] ^ W[j+4] */
  la       x12, sm3_W_prime
  la       x13, sm3_W

  /* W[68] is located betwemn 8*8 to 9*8*/
  loopi    9, 6
    bn.lid  x21, 0(x13++)
    bn.lid  x22, 0(x13)
    bn.rshi w21, w31, w21  >> 128
    bn.rshi w22, w22, w31  >> 128
    bn.or   w21, w21, w22
    bn.sid  x21, 0(x12++)

  la       x12, sm3_W_prime
  la       x13, sm3_W

  # Obtain W'[j] for 64,  64/8 = 8
  loopi    8, 4
    bn.lid  x21, 0(x12)
    bn.lid  x22, 0(x13++)
    bn.xor  w21, w21, w22
    bn.sid  x21, 0(x12++)
# ------------------------------------------------------------------------

  /* Load state_v */
# W[23] = state_v
  li       x2, 23
  la       x3, state_v
  bn.lid   x2, 0(x3)

  /* Get pointers */
  la       x11, sm3_W_prime
  la       x12, sm3_T
  la       x13, sm3_W
  
  li       x15, 13   
  /* Main compression loop */
  li       x14, 0               /* Round counter */
    bn.lid   x21, 0(x11++)       /* w21 : W'[j] */
    bn.lid   x22, 0(x13++)       /* w22 : W[j] */
    bn.lid   x15, 0(x12++)           /* Tj */
  loopi    8, 121
    loopi   8, 117

      /* SS1 = ROTR7((ROTR20(A) + E + Tj)) */
      bn.and   w24, w20, w23    /* A */  
      bn.rshi  w15, w31, w24 >> 20  
      bn.rshi  w16, w24, w31 >> 244
      bn.and   w16, w20, w16
      bn.or    w15, w15, w16   /*  ROTR12(A) */
      bn.mov   w14, w15

      bn.and   w25, w20, w23 >> 128  /* E */
      bn.add   w15, w15, w25         /* ROTR12(A)+ E */
      bn.and   w15, w20, w15        /*mod 2^32*/

      bn.and   w27, w20, w13
      bn.rshi  w13, w31, w13 >> 32  /* Tj offset++ */
      bn.add   w15, w15, w27         /* + Tj */
      bn.and   w15, w20, w15        /*mod 2^32*/
      
      bn.rshi  w16, w15, w31 >> 249
      bn.rshi  w15, w31, w15 >> 25    /* ROTR7 */
      bn.or    w15, w16, w15
      bn.and   w15, w20, w15   /* W15 = ss1 */
#  ss1 end
#  ss2 start
      bn.xor  w14, w15, w14    /*  W14 = ss2 */
#  ss2 end

      bn.and   w24, w20, w23 >> 0  /* A */
      bn.rshi  w25, w31, w23 >> 32
      bn.and   w25, w20, w25       /* B */
      bn.rshi  w26, w31, w23 >> 64
      bn.and   w26, w20, w26       /* C */

      li       x16, 16
      sub      x16, x14, x16
      srli     x16, x16, 31
      beq      x16, x0, ff_j2
# TT1 start
#  FF_J1
ff_j1:
# FFⱼ(X, Y, Z) = X xor Y xor Z，     GGⱼ(X, Y, Z) = X xor Y xor Z
      bn.xor   w24, w24, w25
      bn.xor   w24, w24, w26      /*FF_J1 0<=j<=15*/

# GGj1
      bn.rshi  w27, w31, w23 >> 128 
      bn.and   w27, w20, w27       /* E */
      bn.rshi  w25, w31, w23 >> 160
      bn.and   w25, w20, w25       /* F */
      bn.rshi  w26, w31, w23 >> 192
      bn.and   w26, w20, w26       /* G */
      bn.xor   w27, w27, w25
      bn.xor   w25, w27, w26      /*w25 = GG_j1 0<=j<=15*/

      bne      x16, x0, ff_end   /*x16 = 1， x0 = 0, so it will definitely jump to ff_end*/
# FF_J1 end
ff_j2:
# FF_J2(X, Y, Z) = (X ∧ Y) ∨ (X ∧ Z) ∨ (Y ∧ Z)  GGⱼ(X, Y, Z) = (X ∧ Y) ∨ (¬X ∧ Z)
      bn.and   w27, w24, w25  /* (X ∧ Y) */
      bn.and   w28, w24, w26  /* (X ∧ Z) */
      bn.and   w29, w25, w26  /* (X ∧ Z) */
      bn.or    w27, w27, w28
      bn.or    w24, w27, w29  /* w24 = FF_J2(X, Y, Z)  16<= j <= 63*/

      bn.rshi  w27, w31, w23 >> 128 
      bn.and   w27, w20, w27       /* E */
      bn.rshi  w25, w31, w23 >> 160
      bn.and   w25, w20, w25       /* F */
      bn.rshi  w26, w31, w23 >> 192
      bn.and   w26, w20, w26       /* G */

      bn.and   w28, w27, w25  /* (X ∧ Y) */
      bn.not    w27, w27
      bn.and   w29, w27, w26  /* (¬X ∧ Z) */
      bn.or    w25, w29, w28

ff_end:
# TT1:
    # w24 = ff_j  w25 = GG_j   w14 = ss2  w15 = ss1.  w23 = state_v  w21 = W'[t]
      bn.rshi  w26, w31, w23 >> 96
      bn.and   w26, w20, w26       /* D */

      bn.and   w27, w20, w21        /* W'[t] */
      bn.rshi  w21, w31, w21 >> 32  /*load next W'[t]*/

      bn.add  w27, w27, w14  /* W'[t] + ss2 */
      bn.add  w27, w27, w26 /* +D */
      bn.add  w14, w27, w24 /* + ff_j => TT1*/
      bn.and   w14, w20, w14  /* TT1 */
# TT2:
#  w14=TT1 w15=ss1 w22=W[t] w23=state_v w25=GG_j w14=ss
      bn.rshi  w26, w31, w23 >> 224
      bn.and   w26, w20, w26       /* H */

      bn.and   w27, w20, w22        /* W[t] */
      bn.rshi  w22, w31, w22 >> 32  /*load next W[t]*/

      bn.add   w26, w26, w15  /* H + SS1 */
      bn.add   w26, w26, w27  /* +W[t] */
      bn.add   w15, w26, w25  /* +GG_j => TT2*/
      bn.and   w15, w20, w15  /* TT2 */


# update state_v 
#  w23=state_v  w14=TT1 w15=TT2

      bn.rshi  w24, w23, w31 >> 224 /* new D H B F */
# clear
      # G
      bn.rshi  w25, w20, w31 >> 64
      bn.not   w25, w25
      bn.and   w24, w24, w25
      # E
      bn.rshi  w25, w20, w31 >> 128
      bn.not   w25, w25
      bn.and   w24, w24, w25
      # C
      bn.rshi  w25, w20, w31 >> 192
      bn.not   w25, w25
      bn.and   w24, w24, w25
      # A
      bn.not   w25, w20
      bn.and   w24, w24, w25
      
# new c
      bn.rshi  w25, w31, w23 >> 32
      bn.and   w25, w20, w25       /* B */
      bn.rshi  w26, w31, w25 >> 23  
      bn.rshi  w27, w25, w31 >> 247
      bn.or    w26, w26, w27
      bn.and   w26, w20, w26
      bn.rshi  w26, w26, w31 >> 192   /*  ROTL9(B) => C */
      bn.or    w24, w24, w26

# new g
      bn.rshi  w25, w31, w23 >> 160
      bn.and   w25, w20, w25       /* F */
      bn.rshi  w26, w31, w25 >> 13
      bn.rshi  w27, w25, w31 >> 237
      bn.or    w26, w26, w27
      bn.and   w26, w20, w26
      bn.rshi  w26, w26, w31 >> 64   /*  ROTL19(F) => G */
      bn.or    w24, w24, w26
# new a
      bn.and   w14, w20, w14
      bn.or    w24, w24, w14

# new  e
      # TT2
      bn.mov   w27,w15
      # TT2 << 9
      bn.rshi  w25, w31, w15 >> 23  
      bn.rshi  w26, w15, w31 >> 247
      bn.or    w25, w25, w26
      bn.and   w25, w20, w25
      # TT2 ^ TT2<<7 
      bn.xor   w27, w25, w27
      # TT2 << 17
      bn.rshi  w25, w31, w15 >> 15  
      bn.rshi  w26, w15, w31 >> 239
      bn.or    w25, w25, w26
      bn.and   w25, w20, w25
      # 
      bn.xor   w27, w25, w27
      
      bn.rshi  w27, w27, w31 >> 128
      bn.or    w23, w24, w27

      li       x2, 23
      la       x3, state_v
      bn.sid   x2, 0(x3)     /*更新当前一轮的向量值。一帧数据需要迭代64轮后，然后和最初的向量异或，得到输出结果*/
      addi   x14, x14, 1

    bn.lid   x21, 0(x11++)       /* w21 : W'[j] */
    bn.lid   x22, 0(x13++)       /* w22 : W[j] */
    bn.lid   x15, 0(x12++)           /* Tj */


    li      x2, 24
    la      x3, state_iv
    bn.lid  x2, 0(x3)  /* W24 = state_iv */

    #  W30 = state_iv ^ state_v
    bn.xor  w30, w23, w24

  ret

.data

/* Byte-swap mask (same as SHA256) */
.balign 32
bswap32_mask:
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff
.word 0x000000ff

/* SM3 round constants */
.balign 32
sm3_T:
  .word  0x79cc4519
  .word  0xf3988a32
  .word  0xe7311465
  .word  0xce6228cb
  .word  0x9cc45197
  .word  0x3988a32f
  .word  0x7311465e
  .word  0xe6228cbc
  .word  0xcc451979
  .word  0x988a32f3
  .word  0x311465e7
  .word  0x6228cbce
  .word  0xc451979c
  .word  0x88a32f39
  .word  0x11465e73
  .word  0x228cbce6
  .word  0x9d8a7a87
  .word  0x3b14f50f
  .word  0x7629ea1e
  .word  0xec53d43c
  .word  0xd8a7a879
  .word  0xb14f50f3
  .word  0x629ea1e7
  .word  0xc53d43ce
  .word  0x8a7a879d
  .word  0x14f50f3b
  .word  0x29ea1e76
  .word  0x53d43cec
  .word  0xa7a879d8
  .word  0x4f50f3b1
  .word  0x9ea1e762
  .word  0x3d43cec5
  .word  0x7a879d8a
  .word  0xf50f3b14
  .word  0xea1e7629
  .word  0xd43cec53
  .word  0xa879d8a7
  .word  0x50f3b14f
  .word  0xa1e7629e
  .word  0x43cec53d
  .word  0x879d8a7a
  .word  0x0f3b14f5
  .word  0x1e7629ea
  .word  0x3cec53d4
  .word  0x79d8a7a8
  .word  0xf3b14f50
  .word  0xe7629ea1
  .word  0xcec53d43
  .word  0x9d8a7a87
  .word  0x3b14f50f
  .word  0x7629ea1e
  .word  0xec53d43c
  .word  0xd8a7a879
  .word  0xb14f50f3
  .word  0x629ea1e7
  .word  0xc53d43ce
  .word  0x8a7a879d
  .word  0x14f50f3b
  .word  0x29ea1e76
  .word  0x53d43cec
  .word  0xa7a879d8
  .word  0x4f50f3b1
  .word  0x9ea1e762
  .word  0x3d43cec5



/* SM3 initial state (IV) */
.balign 32
.globl state_iv
state_iv:
.word 0x7380166f
.word 0x4914b2b9
.word 0x172442d7
.word 0xda8a0600
.word 0xa96f30bc
.word 0x163138aa
.word 0xe38dee4d
.word 0xb0fb0e4e

/* SM3 temporary state (V) */
.balign 32
.globl state_v
state_v:
  .zero 32

/* Message schedule (68 words = 272 bytes) */
.balign 32
sm3_W:
.zero 272

/* W' schedule (64 words = 256 bytes) */
.balign 32
sm3_W_prime:
.zero 256

/*一次计算 最大允许 64*33 = 2112 字节，也就是 num_msg_chunks 最大值只能为33，dmem无法容纳更大的数据量*/
.balign 32
.globl msg
msg:
  .zero 2112

  # .word 0x80636261
  # .zero 56
  # .word 0x18000000


/* "abc" */


/* Length of message (in chunks). */
.balign 4
.globl num_msg_chunks
num_msg_chunks:
.zero 4
