.globl sm2_verify

.text
/**
 * @param[in]  dmem[msg]: message to be verified (256 bits)
 * @param[in]  dmem[r]:   r component of signature (256 bits)
 * @param[in]  dmem[s]:   s component of signature (256 bits)
 * @param[in]  dmem[x]:   affine x-coordinate of public key (256 bits)
 * @param[in]  dmem[y]:   affine y-coordinate of public key (256 bits)
 * @param[out] dmem[x_r]: dmem buffer for reduced affine x_r-coordinate (x_1)
 */
sm2_verify:

  /* init all-zero register */
  bn.xor w31, w31, w31

  /* load domain parameter b from dmem
     w27 <= b = dmem[p256_b] */
  li        x2, 27
  la        x3, p256_b
  bn.lid    x2, 0(x3)

  /* load s of signature from dmem: w0 = s = dmem[s] */
  la        x20, s
  bn.lid    x0, 0(x20)

  /* setup modulus p and Barrett constant */
  li        x2, 29
  la        x3, p256_p
  bn.lid    x2, 0(x3)
  bn.wsrw   MOD, w29
  li        x2, 28
  la        x3, p256_u_p
  bn.lid    x2, 0(x3)

  /* Load second share of secret key d from dmem.
       w1,w2,w3 = dmem[d_zero] */
  la        x16, d_zero
  li        x2, 1
  bn.lid    x2, 0(x16)
  li        x2, 2
  bn.lid    x2, 0(x16)
  li        x2, 3
  bn.lid    x2, 0(x16)

  /* load base point G = (w8, w9) = (x_g, y_g) */
  la        x21, p256_gx
  la        x22, p256_gy

  /* calc s*G */
  jal       x1, scalar_mult_int
  la        x3, proj_sG
  li        x2, 8
  bn.sid    x2, 0(x3++)
  li        x2, 9
  bn.sid    x2, 0(x3++)
  li        x2, 10
  bn.sid    x2, 0(x3++)

  /* load r of signature from dmem: w24 = r = dmem[r] */
  la        x19, r
  li        x2,  24
  bn.lid    x2, 0(x19)

  /* load s of signature from dmem: w0 = s = dmem[s] */
  la        x20, s
  bn.lid    x0, 0(x20)

  li        x2, 25
  la        x3, p256_n
  bn.lid    x2, 0(x3)
  bn.wsrw   MOD, w25
  /* t = w0 <= (r + s) mod n */
  bn.addm   w0, w0, w24

  bn.wsrw   MOD, w29

  li        x2, 1
  bn.lid    x2, 0(x16)
  li        x2, 2
  bn.lid    x2, 0(x16)
  li        x2, 3
  bn.lid    x2, 0(x16)
  
  /* calc t*P */
  la        x21, x
  la        x22, y
  jal       x1, scalar_mult_int

  la        x3, proj_sG
  li        x2, 11
  bn.lid    x2, 0(x3++)
  li        x2, 12
  bn.lid    x2, 0(x3++)
  li        x2, 13
  bn.lid    x2, 0(x3++)
  
  /* calc sG+tP in projective form */
  jal       x1, proj_add

  bn.mov    w8, w11
  bn.mov    w9, w12
  bn.mov    w10, w13
  jal       x1, proj_to_affine

  /* setup modulus n (curve order) and Barrett constant
     MOD <= w29 <= n = dmem[p256_n]; w28 <= u_n = dmem[p256_u_n]  */
  li        x2, 29
  la        x3, p256_n
  bn.lid    x2, 0(x3)
  bn.wsrw   MOD, w29
  li        x2, 28
  la        x3, p256_u_n
  bn.lid    x2, 0(x3)

  li        x2, 24
  la        x3, msg
  bn.lid    x2, 0(x3)
  bn.addm   w24, w24, w11

  la        x3, x_r
  bn.sid    x2, 0(x3)

  ret

.section .data

.globl d_zero
.balign 32
d_zero:
  .zero 32

.section .bss

.globl proj_sG
.balign 32
proj_sG:
  .zero 96

