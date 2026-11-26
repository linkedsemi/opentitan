/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

#ifndef LS_OTBN_ECC_SM2_H_
#define LS_OTBN_ECC_SM2_H_

#include <stddef.h>
#include <stdint.h>

#include "sw/device/lib/crypto/drivers/otbn.h"

#ifdef __cplusplus
extern "C" {
#endif

/**
 * ECC SM2 C API.
 *
 * Wraps OTBN firmware ecc_sm2 to provide SM2 elliptic curve operations:
 *   - Scalar multiplication:      R = d * S
 *   - Base point multiplication:  R = d * G
 *   - Point addition:             R = S + Q
 *   - Double-scalar multiplication: R = d*S + u*Q
 *   - Curve initialization:       validate curve_id == SM2
 *
 * Usage:
 *   1. Compile OTBN firmware: otbn_build.py -o 10_ecc_sm2/ ...
 *   2. Link the generated ecc_sm2.rv32embed.o with Ibex firmware
 *   3. Call the C API functions below
 */

/** Size of an SM2 coordinate in bytes (256-bit). */
#define ECC_SM2_COORD_SIZE 32

/** Size of an SM2 coordinate in uint32_t words. */
#define ECC_SM2_COORD_WORDS (ECC_SM2_COORD_SIZE / sizeof(uint32_t))

/** Status codes for ECC SM2 operations. */
typedef enum ecc_sm2_status {
  /** Success. */
  kEccSm2Ok = 0,
  /** Invalid argument (NULL pointer, etc.). */
  kEccSm2InvalidArg = 1,
  /** OTBN execution error. */
  kEccSm2OtbnError = 2,
} ecc_sm2_status_t;

/**
 * Base point multiplication: R = d * G.
 *
 * Computes the scalar multiple of the SM2 generator point G.
 *
 * @param[in]  scalar_d  Scalar d (8 words, little-endian, 256-bit).
 * @param[out] out_x     Result x-coordinate (8 words, little-endian).
 * @param[out] out_y     Result y-coordinate (8 words, little-endian).
 * @return kEccSm2Ok on success.
 */
ecc_sm2_status_t ecc_sm2_base_mult(const uint32_t *scalar_d,
                                   uint32_t *out_x, uint32_t *out_y);

/**
 * Scalar multiplication: R = d * S.
 *
 * @param[in]  scalar_d  Scalar d (8 words, little-endian).
 * @param[in]  point_x   Point S x-coordinate (8 words, little-endian).
 * @param[in]  point_y   Point S y-coordinate (8 words, little-endian).
 * @param[out] out_x     Result x-coordinate (8 words, little-endian).
 * @param[out] out_y     Result y-coordinate (8 words, little-endian).
 * @return kEccSm2Ok on success.
 */
ecc_sm2_status_t ecc_sm2_scalar_mult(const uint32_t *scalar_d,
                                     const uint32_t *point_x,
                                     const uint32_t *point_y,
                                     uint32_t *out_x, uint32_t *out_y);

/**
 * Point addition: R = P1 + P2.
 *
 * @param[in]  p1_x  Point P1 x-coordinate (8 words, little-endian).
 * @param[in]  p1_y  Point P1 y-coordinate (8 words, little-endian).
 * @param[in]  p2_x  Point P2 x-coordinate (8 words, little-endian).
 * @param[in]  p2_y  Point P2 y-coordinate (8 words, little-endian).
 * @param[out] out_x Result x-coordinate (8 words, little-endian).
 * @param[out] out_y Result y-coordinate (8 words, little-endian).
 * @return kEccSm2Ok on success.
 */
ecc_sm2_status_t ecc_sm2_point_add(const uint32_t *p1_x,
                                   const uint32_t *p1_y,
                                   const uint32_t *p2_x,
                                   const uint32_t *p2_y,
                                   uint32_t *out_x, uint32_t *out_y);

/**
 * Curve initialization: validate that curve_id == SM2.
 *
 * Writes 0x200 to DMEM curve_id and reads back the ok flag.
 *
 * @return kEccSm2Ok if curve_id is valid, kEccSm2OtbnError otherwise.
 */
ecc_sm2_status_t ecc_sm2_curve_init(void);

#ifdef __cplusplus
}
#endif

#endif  // LS_OTBN_ECC_SM2_H_
