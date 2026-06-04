

.section .text
.globl sm2_get_k
.globl sm2_sign
.globl mul256_w24xw25

/*
 * @param[in]  dmem[rand1]:  random scalar for point multiple
 * @param[in]  dmem[msg]: message to be signed (256 bits)
 * @param[in]  dmem[d0]:  first share of private key d (256 bits)
 * @param[out] dmem[r]:   dmem buffer for r component of signature (256 bits)
 * @param[out] dmem[s]:   dmem buffer for s component of signature (256 bits)
 *
 * clobbered registers:
*/
sm2_sign:
/* 获取 rand1 = rand1 mod n*/
    /* Init all-zero register. */
    bn.xor    w31, w31, w31

    jal         x1, sm2_get_k


/* A4: 计算椭圆曲线点(x1,y1)=[k]G 
    output: 
    w11 <= x_a
    w12 <= y_a
*/
    /* 加载rand1的值到w20 ： w20 <= dmem[rand1]*/
    li           x2, 20
    la           x3, rand1
    bn.lid       x2, 0(x3)

    bn.mov      w0, w20
    bn.mov      w1, w31
    bn.mov      w2, w31
    bn.mov      w3, w31
    /* scalar multiplication with base point (projective)
        (x_1, y_1, z_1) = (w8, w9, w10) <= k*G = w0*(dmem[p256_gx], dmem[p256_gy]) */
    la          x21, p256_gx
    la          x22, p256_gy

    # ret
    jal         x1, scalar_mult_int

    /* Convert masked result back to affine coordinates.
        (x_a, y_a) = (w11, w12) */
    jal       x1, proj_to_affine

    # ret
/* A5: r=(e+x1) modn
    output:
    w6 <= r
*/

    /* load msg to w24 :
        w24 <= dmem[msg]
    */
    li        x2, 24
    la        x3, msg
    bn.lid    x2, 0(x3)
    /* w25 <= w11 = x_a */
    bn.mov    w25, w11
    /* load field modulus n from dmem
        w29 <= p = dmem[p256_n] */
    li        x2, 29
    la        x3, p256_n
    bn.lid    x2, 0(x3)

    /* store modulus to MOD WSR
    */
    bn.wsrw   MOD, w29  

    /* load lower 256 bit of Barrett constant u for modulus n from dmem
        w28 <= u = dmem[p256_u_n] */
    li        x2, 28
    la        x3, p256_u_n
    bn.lid    x2, 0(x3)

    /* w6 = r =(w24 + w25) mod p*/
    bn.addm w6, w24, w25
    
/* A6 : s=(((1+dA)^(−1))·(k−r·dA))modn */
    # bn.wsrw   MOD, w29 
    /* load private key from dmem[d0]
        w5 <= p = dmem[d0] */
    li        x2, 5
    la        x3, d0
    bn.lid    x2, 0(x3)

    /* w1 = (d0+1)^-1 mod n
    */
    bn.addi   w0, w5, 1
    jal       x1, mod_inv

    /* 保存s1的值  dmem[s_1] <= (k+1)^-1 mod n*/
    li          x2, 1
    la          x20, s_1
    bn.sid      x2, 0(x20)
    
    bn.mov    w24, w6
    bn.mov    w25, w5
    /* w26 w27 = r*dA =w24 * w25 mod n*/
    jal     x1, mul256_w24xw25

    bn.mov      w19, w27
    bn.mov      w20, w26
    /* load field modulus n from dmem
    w29 < dmem[p256_n] 
    */
    li        x2, 29
    la        x3, p256_n
    bn.lid    x2, 0(x3)
    # w28 <= dmem[p256_u_n] */
    li        x2, 28
    la        x3, p256_u_n
    bn.lid    x2, 0(x3)
    /* 矫正 */
    bn.sel    w22, w28, w31, M
    /* w19 <= r*dA modn*/
    jal     x1, p256_reduce

    /* w20 <= dmem[rand1]*/
    li           x2, 20
    la           x3, rand1
    bn.lid       x2, 0(x3)
    #  w24 <= (k−r·dA))modn
    bn.subm  w24, w20, w19

    #  w25 <= dmem[s_1]
    li           x2, 25
    la           x3, s_1
    bn.lid       x2, 0(x3)

    /* load field modulus n from dmem
    w29 < dmem[p256_n] 
    */
    li        x2, 29
    la        x3, p256_n
    bn.lid    x2, 0(x3)
    # w28 <= dmem[p256_u_n] */
    li        x2, 28
    la        x3, p256_u_n
    bn.lid    x2, 0(x3)

    bn.wsrw   MOD, w29  
    # ret
    jal     x1, mod_mul_256x256
    /*
    return：
        w10 = dmem[s]
        w6 =  dmem[r]
    */

    /* Store s of signature in dmem.
        dmem[s] <= s = w0 */
    la        x20, s
    li        x2, 19
    bn.sid    x2, 0(x20)
    /* Store r of signature in dmem.
        dmem[r] <= r = w0 */
    la        x20, r
    li        x2, 6
    bn.sid    x2, 0(x20)

    ret
/**
 * Get a secret scalar k from dmem.
 *
 * Flags: Flags have no meaning beyond the scope of this subroutine.
 *
 * @param[out]  dmem[rand1]:  rand1: secret scalar rand1 = dmem[rand1] mod n
 *
 * clobbered registers: x2, x3, x20, w20, w29
 * clobbered flag groups: FG0
 */
sm2_get_k:
    /* Load the modulus n from DMEM and store it in MOD.
        MOD <= w29 <= n = dmem[p256_n] */
    li        x2, 29
    la        x3, p256_n
    bn.lid    x2, 0(x3)
    bn.wsrw   MOD, w29
    /*p256_p的值到MOD和w29*/

    /*  读取rand的值到w20 */
    li          x2, 20
    la          x20, rand1
    bn.lid      x2, 0(x20)

    /* reduce random number
        w20 = z <= w20 mod p */
    bn.addm   w20, w20, w31
    #  随机值求模n 到w20

    bn.sid      x2, 0(x20)
    # 求模后的值重新写回rand 1

    ret


/**
 * Unrolled 512=256x256 bit multiplication.
 *
 * Returns c = a x b.
 *
 * Flags: No flags are set in this subroutine
 *
 * @param[in] w24: a, first operand
 * @param[in] w25: b, second operand
 * @param[out] [w26, w27]: c, result
 *
 * clobbered registers: w26, w27
 * clobbered flag groups: none
 */
mul256_w24xw25:
  bn.mulqacc.z          w24.0, w25.0,  0
  bn.mulqacc            w24.1, w25.0, 64
  bn.mulqacc.so  w27.L, w24.0, w25.1, 64
  bn.mulqacc            w24.2, w25.0,  0
  bn.mulqacc            w24.1, w25.1,  0
  bn.mulqacc            w24.0, w25.2,  0
  bn.mulqacc            w24.3, w25.0, 64
  bn.mulqacc            w24.2, w25.1, 64
  bn.mulqacc            w24.1, w25.2, 64
  bn.mulqacc.so  w27.U, w24.0, w25.3, 64
  bn.mulqacc            w24.3, w25.1,  0
  bn.mulqacc            w24.2, w25.2,  0
  bn.mulqacc            w24.1, w25.3,  0
  bn.mulqacc            w24.3, w25.2, 64
  bn.mulqacc.so  w26.L, w24.2, w25.3, 64
  bn.mulqacc.so  w26.U, w24.3, w25.3,  0

  ret


.section .data

/* random scalar rand1 */
.global rand1
.balign 32
rand1:
  .word 0x11050468
  .zero 60

.section .bss

.globl d0
/* private k */
.balign 32
.weak d0
d0:
  .zero 64

/* message digest */
.balign 32
.weak msg
msg:
  .zero 32


.balign 32
s_1:
  .zero 64

/* signature R */
.balign 32
.weak r
r:
  .zero 32

/* signature S */
.balign 32
.weak s
s:
  .zero 32