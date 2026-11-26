/* ecc_p521_hal.h - P-521 ECC HAL using OTBN atomic operations */
#ifndef ECC_P521_HAL_H
#define ECC_P521_HAL_H

#include <stdint.h>
#include <stddef.h>

/* OTBN atomic operation modes */
#define ECC_P521_MODE_FIELD_ADD   0x100
#define ECC_P521_MODE_FIELD_SUB   0x101
#define ECC_P521_MODE_FIELD_MUL   0x102
#define ECC_P521_MODE_POINT_DBL   0x200
#define ECC_P521_MODE_POINT_ADD   0x201

/* DMEM layout */
#define ECC_P521_MODE_OFFSET    0x000
#define ECC_P521_A_OFFSET       0x080   /* Input A / P point */
#define ECC_P521_B_OFFSET       0x110   /* Input B (field) */
#define ECC_P521_P_OFFSET       0x080   /* Alias: P point for point ops */
#define ECC_P521_Q_OFFSET       0x1A0   /* Q point for point_add */
#define ECC_P521_R_OFFSET       0x2C0   /* Result */

#define ECC_P521_COORD_BYTES    96
#define ECC_P521_IMEM_SIZE      (g_ecc_p521_imem_size)
#define ECC_P521_DMEM_SIZE      (g_ecc_p521_dmem_size)
#define ECC_P521_DMEM_TOTAL     2912

/* Firmware binary */
extern const uint8_t g_ecc_p521_imem[];
extern const uint32_t g_ecc_p521_imem_size;
extern const uint8_t g_ecc_p521_dmem[];
extern const uint32_t g_ecc_p521_dmem_size;

/* Platform HAL (must be provided externally) */
extern void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len);
extern void HAL_OTBN_CMD_Write_Polling(uint32_t cmd);

/* Public API: affine coordinates in/out */
void HAL_OTBN_P521_ScalarMult_Polling(const uint8_t *k, const uint8_t *px, const uint8_t *py,
                                      uint8_t *rx, uint8_t *ry);
void HAL_OTBN_P521_BaseMult_Polling(const uint8_t *k, uint8_t *rx, uint8_t *ry);
void HAL_OTBN_P521_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                    const uint8_t *qx, const uint8_t *qy,
                                    uint8_t *rx, uint8_t *ry);

/* Reset IMEM cache — call when switching to a different OTBN module */
void HAL_OTBN_P521_ResetIMEM(void);

#endif /* ECC_P521_HAL_H */
