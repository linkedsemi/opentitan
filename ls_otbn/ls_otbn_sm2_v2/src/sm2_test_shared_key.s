







/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Entrypoint for P-256 ECDSA operations.
 *
 * This binary has the following modes of operation:
 * 1. MODE_KEYGEN: generate a new keypair
 * 2. MODE_SIGN: generate signature using caller-provided secret key
 * 3. MODE_VERIFY: verify a signature
 * 4. MODE_SIDELOAD_KEYGEN: generate a keypair from a sideloaded seed
 * 5. MODE_SIDELOAD_SIGN: generate signature using sideloaded secret key/seed
 */

/**
 * Mode magic values, generated with
 * $ ./util/design/sparse-fsm-encode.py -d 6 -m 5 -n 11 \
 *     --avoid-zero -s 2205231843
 *
 * Call the same utility with the same arguments and a higher -m to generate
 * additional value(s) without changing the others or sacrificing mutual HD.
 *
 * TODO(#17727): in some places the OTBN assembler support for .equ directives
 * is lacking, so they cannot be used in bignum instructions or pseudo-ops such
 * as `li`. If support is added, we could use 32-bit values here instead of
 * 11-bit.
 */
.equ MODE_KEYGEN, 0x3d4
.equ MODE_SIGN, 0x15b
.equ MODE_VERIFY, 0x727
.equ MODE_SHARED_KEY, 0x5ec
# .equ MODE_SIDELOAD_KEYGEN, 0x5e8
# .equ MODE_SIDELOAD_SIGN, 0x49e

/**
 * Make the mode constants visible to Ibex.
 */
.globl MODE_KEYGEN
.globl MODE_SIGN
.globl MODE_VERIFY
.globl MODE_SHARED_KEY
# .globl MODE_SIDELOAD_KEYGEN
# .globl MODE_SIDELOAD_SIGN

.section .text.start
.globl start
start:


  jal x1, shared_key
  /* Invalid mode; fail. */
  unimp
  unimp
  unimp

/**
 * Generate the secret key d0 from a random seed
 *
 * @param[in] dmem[rand1]: random seed.
 * @param[out] dmem[d0]: Private key.
 * @param[out]  dmem[x]: Public key x-coordinate.
 * @param[out]  dmem[y]: Public key y-coordinate.
 */
random_keygen:
  /* Init all-zero register. */
  bn.xor    w31, w31, w31

  /* Generate secret key d in shares.
       dmem[d0] <= rand1 mod n */
  jal      x1, sm2_get_k
    /*  读取rand的值到w20 */
  li          x2, 20
  la          x20, rand1
  bn.lid      x2, 0(x20)

  la          x20, d0
  bn.sid      x2,  0(x20)

  # /* Generate public key d*G.
  #      dmem[x] <= (d*G).x
  #      dmem[y] <= (d*G).y */
  jal      x1, p256_base_mult

  # li          x2,  0
  # la          x20, x
  # bn.lid      x2,  0(x20)

  # li          x2,  1
  # la          x20, y
  # bn.lid      x2,  0(x20)

  # li          x2,  2
  # la          x20, d0
  # bn.lid      x2,  0(x20)



  ecall

/**
 * Generate a signature.
 *
 * @param[in] dmem[rand1]: random seed.
 * @param[in]  dmem[msg]: message to be signed (256 bits)
 * @param[in]  dmem[d0]:  Private key. (256 bits)
 * @param[out]  dmem[r]:   dmem buffer for r component of signature (256 bits)
 * @param[out]  dmem[s]:   dmem buffer for s component of signature (256 bits)
 */
ecdsa_sign:

  /* Generate the signature. */
  jal      x1, sm2_sign

  ecall

/**
 * Verify a signature.
 *
 * The result of the verification is returned in two variables: `ok`
 * indicates whether the signature passed basic validity checks, and `x_r`
 * indicates the recovered value. A signature passes verification only if BOTH:
 * - `ok` is true, and
 * - `x_r` is equal to the original `r` value.
 *
 * If `ok` is false, the value in `x_r` is meaningless; callers
 * should check both.
 *
 * @param[in]  dmem[msg]: message to be verified (256 bits)
 * @param[in]  dmem[r]:   r component of signature (256 bits)
 * @param[in]  dmem[s]:   s component of signature (256 bits)
 * @param[in]  dmem[x]:   affine x-coordinate of public key (256 bits)
 * @param[in]  dmem[y]:   affine y-coordinate of public key (256 bits)

 * @param[out] dmem[x_r]: dmem buffer for reduced affine x_r-coordinate (x_1)
 */
ecdsa_verify:

  la    x21, x
  la    x22, y
  jal   x1,valid_point
  beq    x10, x0, end

  /* Verify the signature (compute x_r). */
  jal      x1, sm2_verify

end:
  ecall


/**
 * Generate a shared key from a secret and public key.
 *
 * Returns the shared key, which is the affine x-coordinate of (d*Q). The
 * shared key is expressed in boolean shares x0, x1 such that the key is (x0 ^
 * x1).
 *
 * If `ok` is false, the public key is invalid and the shared key is
 * meaningless. The value will be either HARDENED_BOOL_TRUE or
 * HARDENED_BOOL_FALSE.
 *
 * This routine runs in constant time.
 *
 * @param[in]       w31: all-zero
 * @param[in]  dmem[k0]: First share of secret key.
 * @param[in]  dmem[k1]: Second share of secret key.
 * @param[in]   dmem[x]: Public key (Q) x-coordinate.
 * @param[in]   dmem[y]: Public key (Q) y-coordinate.
 * @param[out] dmem[ok]: Whether the public key is valid.
 * @param[out]  dmem[x]: x0, first share of shared key.
 * @param[out]  dmem[y]: x1, second share of shared key.
 */
shared_key:

  /* Generate boolean-masked shared key (d*Q).x.
       dmem[x] <= x0
       dmem[y] <= x1 */
  jal      x1, sm2_shared_key

  ecall


.data

/* Operation mode. */
.globl mode
.balign 4
mode:
  .zero 4

/* private k */
.globl d0
.balign 32
d0:
  .word 0x0100fffe
  .word 0x05040302
  .word 0x09080706
  .word 0x0d0c0b0a
  .word 0x11100f0e
  .word 0x15141312
  .word 0x19181716
  .word 0x1d1c1b1a
  .zero 32

.globl d1
.balign 32
d1:
  .zero 64


/* public key x-coordinate */
.globl x
.balign 32
x:
  .word 0x10357d36
  .word 0x9dede6cb
  .word 0xdea48404
  .word 0x859592ad
  .word 0x6404f2fc
  .word 0xe9fd1d0d
  .word 0x437ac790
  .word 0x9dbe1673

/* public key y-coordinate */
.globl y
.balign 32
y:
  .word 0x16d3f25d
  .word 0xa1cef564
  .word 0xf3ac92f5
  .word 0x275ce590
  .word 0x1938019d
  .word 0xede59db5
  .word 0xb729a27c
  .word 0x8c2424a9

.bss
/* message digest */
.globl msg
.balign 32
msg:
  .zero 32

/* signature R */
.globl r
.balign 32
r:
  .zero 32

/* signature S */
.globl s
.balign 32
s:
  .zero 32


  /* verification result x_r (aka x_1) */
.globl x_r
.balign 32
x_r:
  .zero 32

.globl k0
.globl k1
/* random scalar k (in two 320b shares) */
.balign 32
k0:
  .zero 64
  
.balign 32
k1:
  .zero 64

