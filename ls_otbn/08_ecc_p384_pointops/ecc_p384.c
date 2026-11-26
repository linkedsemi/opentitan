/* Copyright lowRISC contributors (OpenTitan project). */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

#include "ecc_p384.h"

#include "sw/device/lib/base/status.h"
#include "sw/device/lib/crypto/drivers/otbn.h"

/* OTBN application symbols (provided by ecc_p384.rv32embed.o) */
OTBN_DECLARE_APP_SYMBOLS(ecc_p384);
static const otbn_app_t kOtbnAppEccP384 = OTBN_APP_T_INIT(ecc_p384);

/* DMEM symbol addresses */
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, mode);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, curve_id);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, ok);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, scalar_d);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, scalar_u);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, px);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, py);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, qx);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, qy);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, rx);
OTBN_DECLARE_SYMBOL_ADDR(ecc_p384, ry);

static const otbn_addr_t kOtbnVarMode = OTBN_ADDR_T_INIT(ecc_p384, mode);
static const otbn_addr_t kOtbnVarCurveId = OTBN_ADDR_T_INIT(ecc_p384, curve_id);
static const otbn_addr_t kOtbnVarOk = OTBN_ADDR_T_INIT(ecc_p384, ok);
static const otbn_addr_t kOtbnVarScalarD = OTBN_ADDR_T_INIT(ecc_p384, scalar_d);
static const otbn_addr_t kOtbnVarScalarU = OTBN_ADDR_T_INIT(ecc_p384, scalar_u);
static const otbn_addr_t kOtbnVarPx = OTBN_ADDR_T_INIT(ecc_p384, px);
static const otbn_addr_t kOtbnVarPy = OTBN_ADDR_T_INIT(ecc_p384, py);
static const otbn_addr_t kOtbnVarQx = OTBN_ADDR_T_INIT(ecc_p384, qx);
static const otbn_addr_t kOtbnVarQy = OTBN_ADDR_T_INIT(ecc_p384, qy);
static const otbn_addr_t kOtbnVarRx = OTBN_ADDR_T_INIT(ecc_p384, rx);
static const otbn_addr_t kOtbnVarRy = OTBN_ADDR_T_INIT(ecc_p384, ry);

/* Operation mode constants (matching main.s MODE_* equates) */
enum {
  kModeScalarMult = 1,
  kModePointAdd = 2,
  kModeDoubleScalar = 3,
  kModeCurveInit = 4,
  kModeBaseMult = 5,
};

enum {
  kModeWords = 1,
  kCoordWords = ECC_P384_COORD_WORDS,
};

static ecc_p384_status_t load_app(void) {
  status_t status = otbn_load_app(kOtbnAppEccP384);
  if (!status_ok(status)) {
    return kEccP384OtbnError;
  }
  return kEccP384Ok;
}

static ecc_p384_status_t write_mode(uint32_t mode) {
  status_t status = otbn_dmem_write(kModeWords, &mode, kOtbnVarMode);
  if (!status_ok(status)) {
    return kEccP384OtbnError;
  }
  return kEccP384Ok;
}

static ecc_p384_status_t execute_and_wait(void) {
  status_t status = otbn_execute();
  if (!status_ok(status)) {
    return kEccP384OtbnError;
  }
  status = otbn_busy_wait_for_done();
  if (!status_ok(status)) {
    return kEccP384OtbnError;
  }
  return kEccP384Ok;
}

ecc_p384_status_t ecc_p384_base_mult(const uint32_t *scalar_d,
                                     uint32_t *out_x, uint32_t *out_y) {
  if (scalar_d == NULL || out_x == NULL || out_y == NULL) {
    return kEccP384InvalidArg;
  }

  ecc_p384_status_t st = load_app();
  if (st != kEccP384Ok) return st;

  st = write_mode(kModeBaseMult);
  if (st != kEccP384Ok) return st;

  status_t status = otbn_dmem_write(kCoordWords, scalar_d, kOtbnVarScalarD);
  if (!status_ok(status)) return kEccP384OtbnError;

  st = execute_and_wait();
  if (st != kEccP384Ok) return st;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRx, out_x);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRy, out_y);
  if (!status_ok(status)) return kEccP384OtbnError;

  otbn_dmem_sec_wipe();
  return kEccP384Ok;
}

ecc_p384_status_t ecc_p384_scalar_mult(const uint32_t *scalar_d,
                                       const uint32_t *point_x,
                                       const uint32_t *point_y,
                                       uint32_t *out_x, uint32_t *out_y) {
  if (scalar_d == NULL || point_x == NULL || point_y == NULL ||
      out_x == NULL || out_y == NULL) {
    return kEccP384InvalidArg;
  }

  ecc_p384_status_t st = load_app();
  if (st != kEccP384Ok) return st;

  st = write_mode(kModeScalarMult);
  if (st != kEccP384Ok) return st;

  status_t status = otbn_dmem_write(kCoordWords, scalar_d, kOtbnVarScalarD);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_write(kCoordWords, point_x, kOtbnVarPx);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_write(kCoordWords, point_y, kOtbnVarPy);
  if (!status_ok(status)) return kEccP384OtbnError;

  st = execute_and_wait();
  if (st != kEccP384Ok) return st;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRx, out_x);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRy, out_y);
  if (!status_ok(status)) return kEccP384OtbnError;

  otbn_dmem_sec_wipe();
  return kEccP384Ok;
}

ecc_p384_status_t ecc_p384_point_add(const uint32_t *p1_x,
                                     const uint32_t *p1_y,
                                     const uint32_t *p2_x,
                                     const uint32_t *p2_y,
                                     uint32_t *out_x, uint32_t *out_y) {
  if (p1_x == NULL || p1_y == NULL || p2_x == NULL || p2_y == NULL ||
      out_x == NULL || out_y == NULL) {
    return kEccP384InvalidArg;
  }

  ecc_p384_status_t st = load_app();
  if (st != kEccP384Ok) return st;

  st = write_mode(kModePointAdd);
  if (st != kEccP384Ok) return st;

  status_t status = otbn_dmem_write(kCoordWords, p1_x, kOtbnVarPx);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_write(kCoordWords, p1_y, kOtbnVarPy);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_write(kCoordWords, p2_x, kOtbnVarQx);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_write(kCoordWords, p2_y, kOtbnVarQy);
  if (!status_ok(status)) return kEccP384OtbnError;

  st = execute_and_wait();
  if (st != kEccP384Ok) return st;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRx, out_x);
  if (!status_ok(status)) return kEccP384OtbnError;

  status = otbn_dmem_read(kCoordWords, kOtbnVarRy, out_y);
  if (!status_ok(status)) return kEccP384OtbnError;

  otbn_dmem_sec_wipe();
  return kEccP384Ok;
}

ecc_p384_status_t ecc_p384_curve_init(void) {
  ecc_p384_status_t st = load_app();
  if (st != kEccP384Ok) return st;

  st = write_mode(kModeCurveInit);
  if (st != kEccP384Ok) return st;

  uint32_t curve_id = 0x200;
  status_t status = otbn_dmem_write(kModeWords, &curve_id, kOtbnVarCurveId);
  if (!status_ok(status)) return kEccP384OtbnError;

  st = execute_and_wait();
  if (st != kEccP384Ok) return st;

  uint32_t ok_val = 0;
  status = otbn_dmem_read(kModeWords, kOtbnVarOk, &ok_val);
  if (!status_ok(status)) return kEccP384OtbnError;

  otbn_dmem_sec_wipe();

  return ok_val == 1 ? kEccP384Ok : kEccP384OtbnError;
}
