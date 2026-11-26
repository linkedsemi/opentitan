/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/* P-521 point operations in Jacobian coordinates.
 *
 * NOTE: These functions assume inputs are valid non-identity points
 * in Jacobian coordinates. The caller (C-layer Montgomery ladder)
 * guarantees that POINT_ADD never receives P == Q.
 */

.text
.globl proj_dbl_p521
.globl proj_add_p521
.globl _load_coord
.globl _store_coord

/* Coordinate size: 3 WDRs = 96 bytes */
.equ COORD_SIZE, 96

/* Point field offsets */
.equ PT_X, 0
.equ PT_Y, 96
.equ PT_Z, 192

/* proj_dbl_p521 scratch offsets (relative to x30) */
.equ DBL_X1, 0
.equ DBL_Y1, 96
.equ DBL_Z1, 192
.equ DBL_DELTA, 288
.equ DBL_GAMMA, 384
.equ DBL_BETA, 480
.equ DBL_T1, 576
.equ DBL_T2, 672
.equ DBL_T3, 768
.equ DBL_ALPHA, 864
.equ DBL_ALPHASQ, 960
.equ DBL_BETAX, 1056
.equ DBL_G2, 1152
.equ DBL_T7, 1248
.equ DBL_T8, 1344

/* proj_add_p521 scratch offsets */
.equ ADD_Z2Z2, 0
.equ ADD_U1, 96
.equ ADD_Z1Z1, 192
.equ ADD_U2, 288
.equ ADD_Z2CUBED, 384
.equ ADD_S1, 480
.equ ADD_Z1CUBED, 576
.equ ADD_S2, 672
.equ ADD_H, 768
.equ ADD_I, 864
.equ ADD_J, 960
.equ ADD_R, 1056
.equ ADD_V, 1152
.equ ADD_R2, 1248
.equ ADD_2V, 1344
.equ ADD_R2MJ, 1440
/* Reuse ADD_Z2Z2 and ADD_Z1Z1 slots (no longer needed by Z3 computation) */
.equ ADD_Z1Z2, 0
.equ ADD_Z1Z2_2, 192

/**
 * Load 3-WDR coordinate from dmem[x10] into w0,w1,w2.
 * Clobbers: x2.
 */
_load_coord:
  li      x2, 0
  bn.lid  x2, 0(x10)
  li      x2, 1
  bn.lid  x2, 32(x10)
  li      x2, 2
  bn.lid  x2, 64(x10)
  ret

/**
 * Store 3-WDR coordinate from w0,w1,w2 to dmem[x10].
 * Clobbers: x2.
 */
_store_coord:
  li      x2, 0
  bn.sid  x2, 0(x10)
  li      x2, 1
  bn.sid  x2, 32(x10)
  li      x2, 2
  bn.sid  x2, 64(x10)
  ret

/**
 * Copy 3-WDR coordinate from w0,w1,w2 to w3,w4,w5.
 */
_copy_coord:
  bn.mov  w3, w0
  bn.mov  w4, w1
  bn.mov  w5, w2
  ret

/**
 * Point doubling: R = 2*P.
 * Inputs: x26 = ptr to P, x28 = ptr to R (can be same as P).
 * Clobbers: w0-w10, flags.
 */
proj_dbl_p521:
  addi    x29, x1, 0

  /* Load X1 -> scratch X1 */
  addi    x10, x26, PT_X
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_X1
  jal     x1, _store_coord

  /* Load Y1 -> scratch Y1 */
  addi    x10, x26, PT_Y
  jal     x1, _load_coord
  addi    x10, x30, DBL_Y1
  jal     x1, _store_coord

  /* Load Z1 -> scratch Z1 */
  addi    x10, x26, PT_Z
  jal     x1, _load_coord
  addi    x10, x30, DBL_Z1
  jal     x1, _store_coord

  /* delta = Z1^2 */
  addi    x10, x30, DBL_Z1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_DELTA
  jal     x1, _store_coord

  /* gamma = Y1^2 */
  addi    x10, x30, DBL_Y1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_GAMMA
  jal     x1, _store_coord

  /* beta = X1 * gamma */
  addi    x10, x30, DBL_GAMMA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_X1
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_BETA
  jal     x1, _store_coord

  /* t1 = X1 - delta */
  addi    x10, x30, DBL_DELTA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_X1
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, DBL_T1
  jal     x1, _store_coord

  /* t2 = X1 + delta */
  addi    x10, x30, DBL_DELTA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_X1
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_T2
  jal     x1, _store_coord

  /* t3 = t1 * t2 */
  addi    x10, x30, DBL_T2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_T1
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_T3
  jal     x1, _store_coord

  /* alpha = 3 * t3 = t3 + t3 + t3 */
  addi    x10, x30, DBL_T3
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_T3
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* 2*t3 */
  addi    x10, x30, DBL_T3
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* 3*t3 */
  addi    x10, x30, DBL_ALPHA
  jal     x1, _store_coord

  /* alpha^2 */
  addi    x10, x30, DBL_ALPHA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_ALPHA
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_ALPHASQ
  jal     x1, _store_coord

  /* beta2 = 2*beta */
  addi    x10, x30, DBL_BETA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETA
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* beta4 = 2*beta2 = 4*beta */
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* beta8 = 2*beta4 = 8*beta */
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* X3 = alpha^2 - 8*beta */
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_ALPHASQ
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x28, PT_X
  jal     x1, _store_coord

  /* Z3 = (Y1 + Z1)^2 - gamma - delta */
  addi    x10, x30, DBL_Z1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_Y1
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* t4 = Y1+Z1; result in w0-w2 and w3-w5 */
  jal     x1, p521_mulmod_p     /* (Y1+Z1)^2 = (Y1+Z1)*(Y1+Z1) */
  addi    x10, x30, DBL_T7
  jal     x1, _store_coord

  addi    x10, x30, DBL_GAMMA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_T7
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, DBL_T7
  jal     x1, _store_coord

  addi    x10, x30, DBL_DELTA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_T7
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x28, PT_Z
  jal     x1, _store_coord

  /* Recompute beta = X1 * gamma */
  addi    x10, x30, DBL_GAMMA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_X1
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* beta2 = 2*beta */
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* beta4 = 4*beta */
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_BETAX
  jal     x1, _store_coord

  /* t7 = 4*beta - X3 */
  addi    x10, x28, PT_X
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_BETAX
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, DBL_T7
  jal     x1, _store_coord

  /* t8 = alpha * t7 */
  addi    x10, x30, DBL_T7
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_ALPHA
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_T8
  jal     x1, _store_coord

  /* g2 = gamma^2 */
  addi    x10, x30, DBL_GAMMA
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_GAMMA
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, DBL_G2
  jal     x1, _store_coord

  /* 2*g2 */
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_G2
  jal     x1, _store_coord

  /* 4*g2 */
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_G2
  jal     x1, _store_coord

  /* 8*g2 */
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, DBL_G2
  jal     x1, _store_coord

  /* Y3 = t8 - 8*g2 */
  addi    x10, x30, DBL_G2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, DBL_T8
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x28, PT_Y
  jal     x1, _store_coord

  addi    x1, x29, 0
  ret

/**
 * Point addition: R = P + Q.
 * Inputs: x26 = ptr to P, x27 = ptr to Q, x28 = ptr to R.
 * Clobbers: w0-w10, flags.
 *
 * NOTE: The C-layer Montgomery ladder guarantees P != Q and
 * neither P nor Q is the identity point. This function does
 * NOT handle the P==Q or identity cases.
 */
proj_add_p521:
  addi    x29, x1, 0

  /* U1 = X1 * Z2^2 */
  addi    x10, x27, PT_Z
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x27, PT_Z
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_Z2Z2
  jal     x1, _store_coord

  addi    x10, x30, ADD_Z2Z2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x26, PT_X
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_U1
  jal     x1, _store_coord

  /* U2 = X2 * Z1^2 */
  addi    x10, x26, PT_Z
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x26, PT_Z
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_Z1Z1
  jal     x1, _store_coord

  addi    x10, x30, ADD_Z1Z1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x27, PT_X
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_U2
  jal     x1, _store_coord

  /* S1 = Y1 * Z2^3 */
  addi    x10, x27, PT_Z
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_Z2Z2
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_Z2CUBED
  jal     x1, _store_coord

  addi    x10, x30, ADD_Z2CUBED
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x26, PT_Y
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_S1
  jal     x1, _store_coord

  /* S2 = Y2 * Z1^3 */
  addi    x10, x26, PT_Z
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_Z1Z1
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_Z1CUBED
  jal     x1, _store_coord

  addi    x10, x30, ADD_Z1CUBED
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x27, PT_Y
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_S2
  jal     x1, _store_coord

  /* H = U2 - U1 */
  addi    x10, x30, ADD_U1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_U2
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, ADD_H
  jal     x1, _store_coord

  /* I = (2*H)^2 */
  addi    x10, x30, ADD_H
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_H
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* 2*H; result now in w0-w2 and w3-w5 */
  jal     x1, p521_mulmod_p     /* (2H)^2 = (2H)*(2H) */
  addi    x10, x30, ADD_I
  jal     x1, _store_coord

  /* J = H * I */
  addi    x10, x30, ADD_I
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_H
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_J
  jal     x1, _store_coord

  /* r = 2*(S2 - S1) */
  addi    x10, x30, ADD_S1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_S2
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p    /* S2 - S1 */
  addi    x10, x30, ADD_R
  jal     x1, _store_coord

  addi    x10, x30, ADD_R
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* 2*(S2-S1) */
  addi    x10, x30, ADD_R
  jal     x1, _store_coord

  /* V = U1 * I */
  addi    x10, x30, ADD_I
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_U1
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_V
  jal     x1, _store_coord

  /* X3 = r^2 - J - 2*V */
  addi    x10, x30, ADD_R
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_R2
  jal     x1, _store_coord

  /* 2*V */
  addi    x10, x30, ADD_V
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_V
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, ADD_2V
  jal     x1, _store_coord

  /* r^2 - J */
  addi    x10, x30, ADD_J
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R2
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, ADD_R2MJ
  jal     x1, _store_coord

  /* X3 = (r^2 - J) - 2*V */
  addi    x10, x30, ADD_2V
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R2MJ
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x28, PT_X
  jal     x1, _store_coord

  /* Y3 = r*(V - X3) - 2*S1*J */
  /* Reuse ADD_R2, ADD_2V, ADD_R2MJ (freed after X3 stored) */
  addi    x10, x28, PT_X
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_V
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x30, ADD_R2
  jal     x1, _store_coord

  addi    x10, x30, ADD_R2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_2V
  jal     x1, _store_coord

  /* 2*S1 */
  addi    x10, x30, ADD_S1
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_S1
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p
  addi    x10, x30, ADD_R2MJ
  jal     x1, _store_coord

  /* 2*S1*J */
  addi    x10, x30, ADD_J
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_R2MJ
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_R2
  jal     x1, _store_coord

  /* Y3 = r*(V-X3) - 2*S1*J */
  addi    x10, x30, ADD_R2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_2V
  jal     x1, _load_coord
  jal     x1, p521_sub_mod_p
  addi    x10, x28, PT_Y
  jal     x1, _store_coord

  /* Z3 = 2*Z1*Z2*H */
  addi    x10, x27, PT_Z
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x26, PT_Z
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x30, ADD_Z1Z2
  jal     x1, _store_coord

  addi    x10, x30, ADD_Z1Z2
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_Z1Z2
  jal     x1, _load_coord
  jal     x1, p521_add_mod_p    /* 2*Z1*Z2 */
  addi    x10, x30, ADD_Z1Z2_2
  jal     x1, _store_coord

  addi    x10, x30, ADD_H
  jal     x1, _load_coord
  jal     x1, _copy_coord
  addi    x10, x30, ADD_Z1Z2_2
  jal     x1, _load_coord
  jal     x1, p521_mulmod_p
  addi    x10, x28, PT_Z
  jal     x1, _store_coord

  addi    x1, x29, 0
  ret
