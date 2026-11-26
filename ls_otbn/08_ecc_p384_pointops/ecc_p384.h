/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

#ifndef LS_OTBN_ECC_P384_H_
#define LS_OTBN_ECC_P384_H_

#include <stddef.h>
#include <stdint.h>

#include "sw/device/lib/crypto/drivers/otbn.h"

#ifdef __cplusplus
extern "C" {
#endif

/**
 * ECC P-384 C API.
 *
 * Wraps OTBN firmware ecc_p384 to provide NIST P-384 elliptic curve operations:
 *   - Scalar multiplication:      R = d * S
 *   - Base point multiplication:  R = d * G
 *   - Point addition:             R = S + Q
 *   - Double-scalar multiplication: R = d*S + u*Q
 *   - Curve initialization:       validate curve_id == P384
 *
 * Usage:
 *   1. Compile OTBN firmware: otbn_build.py -o 08_ecc_p384/ ...
 *   2. Link the generated ecc_p384.rv32embed.o with Ibex firmware
 *   3. Call the C API functions below
 */

/** Size of a P-384 coordinate in bytes (384-bit). */
#define ECC_P384_COORD_SIZE 48

/** Size of a P-384 coordinate in uint32_t words. */
#define ECC_P384_COORD_WORDS (ECC_P384_COORD_SIZE / sizeof(uint32_t))

/** Status codes for ECC P-384 operations. */
typedef enum ecc_p384_status {
  /** Success. */
  kEccP384Ok = 0,
  /** Invalid argument (NULL pointer, etc.). */
  kEccP384InvalidArg = 1,
  /** OTBN execution error. */
  kEccP384OtbnError = 2,
} ecc_p384_status_t;

/**
 * Base point multiplication: R = d * G.
 *
 * Computes the scalar multiple of the P-384 generator point G.
 *
 * @param[in]  scalar_d  Scalar d (12 words, little-endian, 384-bit).
 * @param[out] out_x     Result x-coordinate (12 words, little-endian).
 * @param[out] out_y     Result y-coordinate (12 words, little-endian).
 * @return kEccP384Ok on success.
 */
ecc_p384_status_t ecc_p384_base_mult(const uint32_t *scalar_d,
                                     uint32_t *out_x, uint32_t *out_y);

/**
 * Scalar multiplication: R = d * S.
 *
 * @param[in]  scalar_d  Scalar d (12 words, little-endian).
 * @param[in]  point_x   Point S x-coordinate (12 words, little-endian).
 * @param[in]  point_y   Point S y-coordinate (12 words, little-endian).
 * @param[out] out_x     Result x-coordinate (12 words, little-endian).
 * @param[out] out_y     Result y-coordinate (12 words, little-endian).
 * @return kEccP384Ok on success.
 */
ecc_p384_status_t ecc_p384_scalar_mult(const uint32_t *scalar_d,
                                       const uint32_t *point_x,
                                       const uint32_t *point_y,
                                       uint32_t *out_x, uint32_t *out_y);

/**
 * Point addition: R = P1 + P2.
 *
 * @param[in]  p1_x  Point P1 x-coordinate (12 words, little-endian).
 * @param[in]  p1_y  Point P1 y-coordinate (12 words, little-endian).
 * @param[in]  p2_x  Point P2 x-coordinate (12 words, little-endian).
 * @param[in]  p2_y  Point P2 y-coordinate (12 words, little-endian).
 * @param[out] out_x Result x-coordinate (12 words, little-endian).
 * @param[out] out_y Result y-coordinate (12 words, little-endian).
 * @return kEccP384Ok on success.
 */
ecc_p384_status_t ecc_p384_point_add(const uint32_t *p1_x,
                                     const uint32_t *p1_y,
                                     const uint32_t *p2_x,
                                     const uint32_t *p2_y,
                                     uint32_t *out_x, uint32_t *out_y);

/**
 * Curve initialization: validate that curve_id == P384.
 *
 * Writes 0x200 to DMEM curve_id and reads back the ok flag.
 *
 * @return kEccP384Ok if curve_id is valid, kEccP384OtbnError otherwise.
 */
ecc_p384_status_t ecc_p384_curve_init(void);

#ifdef __cplusplus
}
#endif

#endif  // LS_OTBN_ECC_P384_H_
