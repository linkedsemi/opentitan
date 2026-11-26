/* P-521 ECC HAL for atomic OTBN operations */
#include "ecc_p521_hal.h"
#include "ecc_p521_firmware.h"
#include <string.h>

/* ========== Jacobian point type ========== */

typedef struct {
    uint8_t x[96];
    uint8_t y[96];
    uint8_t z[96];
} p521_jpoint_t;

/* Identity point: (0, 1, 0) */
static const p521_jpoint_t P521_IDENTITY = {
    .x = {0}, .y = {[0]=1}, .z = {0}
};

/* ========== OTBN firmware setup ========== */

static int g_imem_loaded = 0;

/* Load IMEM once, clear+write DMEM for each operation */
static void ecc_p521_load_imem_once(void)
{
    if (!g_imem_loaded) {
        HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_ecc_p521_imem, ECC_P521_IMEM_SIZE);
        g_imem_loaded = 1;
    }
}

static void ecc_p521_reset_dmem(void)
{
    HAL_OTBN_DMEM_Set(0, 0, ECC_P521_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_ecc_p521_dmem, ECC_P521_DMEM_SIZE);
}

static void p521_write_coord(uint32_t offset, const uint8_t *src)
{
    uint8_t buf[96];
    memset(buf, 0, 96);
    memcpy(buf, src, 66);
    HAL_OTBN_DMEM_Write(offset, (const uint32_t *)buf, 96);
}

static void p521_read_coord(uint32_t offset, uint8_t *dst)
{
    uint8_t buf[96];
    HAL_OTBN_DMEM_Read(offset, (uint32_t *)buf, 96);
    memcpy(dst, buf, 66);
}

/* ========== OTBN atomic operation wrappers ========== */

static void otbn_field_op(uint32_t mode, const uint8_t *a, const uint8_t *b, uint8_t *c)
{
    ecc_p521_load_imem_once();
    ecc_p521_reset_dmem();
    HAL_OTBN_DMEM_Write(ECC_P521_MODE_OFFSET, &mode, sizeof(uint32_t));
    p521_write_coord(ECC_P521_P_OFFSET, a);
    p521_write_coord(ECC_P521_Q_OFFSET, b);
    HAL_OTBN_CMD_Write_Polling(1);
    p521_read_coord(ECC_P521_R_OFFSET, c);
}

static void otbn_field_add(const uint8_t *a, const uint8_t *b, uint8_t *c)
{
    otbn_field_op(ECC_P521_MODE_FIELD_ADD, a, b, c);
}

static void otbn_field_sub(const uint8_t *a, const uint8_t *b, uint8_t *c)
{
    otbn_field_op(ECC_P521_MODE_FIELD_SUB, a, b, c);
}

static void otbn_field_mul(const uint8_t *a, const uint8_t *b, uint8_t *c)
{
    otbn_field_op(ECC_P521_MODE_FIELD_MUL, a, b, c);
}

static void otbn_point_dbl(const p521_jpoint_t *p, p521_jpoint_t *r)
{
    ecc_p521_load_imem_once();
    ecc_p521_reset_dmem();
    uint32_t mode = ECC_P521_MODE_POINT_DBL;
    HAL_OTBN_DMEM_Write(ECC_P521_MODE_OFFSET, &mode, sizeof(uint32_t));
    p521_write_coord(ECC_P521_P_OFFSET, p->x);
    p521_write_coord(ECC_P521_P_OFFSET + 96, p->y);
    p521_write_coord(ECC_P521_P_OFFSET + 192, p->z);
    HAL_OTBN_CMD_Write_Polling(1);
    p521_read_coord(ECC_P521_R_OFFSET, r->x);
    p521_read_coord(ECC_P521_R_OFFSET + 96, r->y);
    p521_read_coord(ECC_P521_R_OFFSET + 192, r->z);
}

static void otbn_point_add(const p521_jpoint_t *p, const p521_jpoint_t *q, p521_jpoint_t *r)
{
    ecc_p521_load_imem_once();
    ecc_p521_reset_dmem();
    uint32_t mode = ECC_P521_MODE_POINT_ADD;
    HAL_OTBN_DMEM_Write(ECC_P521_MODE_OFFSET, &mode, sizeof(uint32_t));
    p521_write_coord(ECC_P521_P_OFFSET, p->x);
    p521_write_coord(ECC_P521_P_OFFSET + 96, p->y);
    p521_write_coord(ECC_P521_P_OFFSET + 192, p->z);
    p521_write_coord(ECC_P521_Q_OFFSET, q->x);
    p521_write_coord(ECC_P521_Q_OFFSET + 96, q->y);
    p521_write_coord(ECC_P521_Q_OFFSET + 192, q->z);
    HAL_OTBN_CMD_Write_Polling(1);
    p521_read_coord(ECC_P521_R_OFFSET, r->x);
    p521_read_coord(ECC_P521_R_OFFSET + 96, r->y);
    p521_read_coord(ECC_P521_R_OFFSET + 192, r->z);
}

static void p521_jpoint_copy(p521_jpoint_t *dst, const p521_jpoint_t *src)
{
    memcpy(dst, src, sizeof(p521_jpoint_t));
}

/* ========== P-521 C field arithmetic (for Jacobian→affine) ========== */

static const uint8_t p521_p_bytes[66] = {
    0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff, 0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff,
    0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff, 0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff,
    0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff, 0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff,
    0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff, 0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff,
    0x01,0x00
};

static void c_p521_mul(uint8_t *result, const uint8_t *a, const uint8_t *b)
{
    uint8_t prod[132];
    memset(prod, 0, sizeof(prod));
    for (int i = 0; i < 66; i++) {
        uint16_t carry = 0;
        for (int j = 0; j < 66; j++) {
            uint16_t v = (uint16_t)a[i] * b[j] + prod[i+j] + carry;
            prod[i+j] = (uint8_t)v;
            carry = v >> 8;
        }
        prod[i+66] = (uint8_t)carry;
    }
    for (int round = 0; round < 2; round++) {
        uint8_t high[66];
        memset(high, 0, 66);
        for (int i = 0; i < 65; i++)
            high[i] = (prod[65+i] >> 1) | (prod[66+i] << 7);
        high[65] = prod[130] >> 1;
        prod[64] &= 0x01;
        memset(prod + 65, 0, 67);
        uint16_t carry = 0;
        for (int i = 0; i < 66; i++) {
            uint16_t s = (uint16_t)prod[i] + high[i] + carry;
            prod[i] = (uint8_t)s;
            carry = s >> 8;
        }
        if (carry) {
            prod[64] &= 0x01;
            uint16_t c = 1;
            for (int i = 0; i < 66 && c; i++) {
                uint16_t s = (uint16_t)prod[i] + c;
                prod[i] = (uint8_t)s;
                c = s >> 8;
            }
        }
    }
    memcpy(result, prod, 66);
}

static void c_p521_inv(uint8_t *result, const uint8_t *a)
{
    uint8_t exp[66];
    memcpy(exp, p521_p_bytes, 66);
    uint16_t borrow = 2;
    for (int i = 0; i < 66; i++) {
        uint16_t d = (uint16_t)exp[i] - borrow;
        exp[i] = (uint8_t)d;
        borrow = (d >> 8) & 1;
        if (!borrow) break;
    }
    uint8_t base[66];
    memcpy(base, a, 66);
    memset(result, 0, 66);
    result[0] = 1;
    for (int i = 520; i >= 0; i--) {
        uint8_t tmp[66];
        c_p521_mul(tmp, result, result);
        memcpy(result, tmp, 66);
        if (exp[i/8] & (1 << (i%8))) {
            c_p521_mul(tmp, result, base);
            memcpy(result, tmp, 66);
        }
    }
}

static void p521_jacobian_to_affine(uint8_t *ax, uint8_t *ay,
                                     const uint8_t *jx, const uint8_t *jy, const uint8_t *jz)
{
    int z_zero = 1;
    for (int i = 0; i < 66; i++) {
        if (jz[i]) { z_zero = 0; break; }
    }
    if (z_zero) {
        memset(ax, 0, 66);
        memset(ay, 0, 66);
        return;
    }
    uint8_t z_inv[66], z2[66], z3[66];
    c_p521_inv(z_inv, jz);
    c_p521_mul(z2, z_inv, z_inv);
    c_p521_mul(z3, z2, z_inv);
    c_p521_mul(ax, jx, z2);
    c_p521_mul(ay, jy, z3);
}

/* ========== Montgomery Ladder ========== */

static void p521_scalar_mult_jacobian(const uint8_t *k,
                                       const p521_jpoint_t *p_in,
                                       p521_jpoint_t *result)
{
    p521_jpoint_t R0, R1, tmp;
    p521_jpoint_copy(&R0, &P521_IDENTITY);
    p521_jpoint_copy(&R1, p_in);

    for (int i = 520; i >= 0; i--) {
        int bit = (k[i / 8] >> (i % 8)) & 1;

        if (bit == 0) {
            p521_jpoint_copy(&tmp, &R0);
            p521_jpoint_copy(&R0, &R1);
            p521_jpoint_copy(&R1, &tmp);
        }

        p521_jpoint_t sum, dbl;
        otbn_point_add(&R0, &R1, &sum);
        otbn_point_dbl(&R1, &dbl);
        p521_jpoint_copy(&R0, &sum);
        p521_jpoint_copy(&R1, &dbl);

        if (bit == 0) {
            p521_jpoint_copy(&tmp, &R0);
            p521_jpoint_copy(&R0, &R1);
            p521_jpoint_copy(&R1, &tmp);
        }
    }

    p521_jpoint_copy(result, &R0);
}

/* ========== Public API ========== */

void HAL_OTBN_P521_ScalarMult_Polling(const uint8_t *k,
                                      const uint8_t *px, const uint8_t *py,
                                      uint8_t *rx, uint8_t *ry)
{
    p521_jpoint_t P_jac, R_jac;
    memcpy(P_jac.x, px, 66);
    memcpy(P_jac.y, py, 66);
    memset(P_jac.z, 0, 96);
    P_jac.z[0] = 1;

    p521_scalar_mult_jacobian(k, &P_jac, &R_jac);
    p521_jacobian_to_affine(rx, ry, R_jac.x, R_jac.y, R_jac.z);
}

void HAL_OTBN_P521_BaseMult_Polling(const uint8_t *k,
                                    uint8_t *rx, uint8_t *ry)
{
    /* G.x and G.y are in the firmware's .data section at known offsets */
    /* For now, we need the caller to provide G via ScalarMult_Polling,
     * or we hardcode G here. Hardcoding for convenience: */
    static const uint8_t gx[66] = {
        0x66,0xbd,0xe5,0xc2,0x31,0x7e,0x7e,0xf9,0x9b,0x42,0x6a,0x85,0xc1,0xb3,0x48,0x33,
        0xde,0xa8,0xff,0xa2,0x27,0xc1,0x1d,0xfe,0x28,0x59,0xe7,0xef,0x77,0x5e,0x4b,0xa1,
        0xba,0x3d,0x4d,0x6b,0x60,0xaf,0x28,0xf8,0x21,0xb5,0x3f,0x05,0x39,0x81,0x64,0x9c,
        0x42,0xb4,0x95,0x23,0x66,0xcb,0x3e,0x9e,0xcd,0xe9,0x04,0x04,0xb7,0x06,0x8e,0x85,
        0xc6,0x00
    };
    static const uint8_t gy[66] = {
        0x50,0x66,0xd1,0x9f,0x76,0x94,0xbe,0x88,0x40,0xc2,0x72,0xa2,0x86,0x70,0x3c,0x35,
        0x61,0x07,0xad,0x3f,0x01,0xb9,0x50,0xc5,0x40,0x26,0xf4,0x5e,0x99,0x72,0xee,0x97,
        0x2c,0x66,0x3e,0x27,0x17,0xbd,0xaf,0x17,0x68,0x44,0x9b,0x57,0x49,0x44,0xf5,0x98,
        0xd9,0x1b,0x7d,0x2c,0xb4,0x5f,0x8a,0x5c,0x04,0xc0,0x3b,0x9a,0x78,0x6a,0x29,0x39,
        0x18,0x01
    };
    HAL_OTBN_P521_ScalarMult_Polling(k, gx, gy, rx, ry);
}

void HAL_OTBN_P521_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                    const uint8_t *qx, const uint8_t *qy,
                                    uint8_t *rx, uint8_t *ry)
{
    p521_jpoint_t P_jac, Q_jac, R_jac;
    memcpy(P_jac.x, px, 66);
    memcpy(P_jac.y, py, 66);
    memset(P_jac.z, 0, 96);
    P_jac.z[0] = 1;
    memcpy(Q_jac.x, qx, 66);
    memcpy(Q_jac.y, qy, 66);
    memset(Q_jac.z, 0, 96);
    Q_jac.z[0] = 1;

    otbn_point_add(&P_jac, &Q_jac, &R_jac);
    p521_jacobian_to_affine(rx, ry, R_jac.x, R_jac.y, R_jac.z);
}

void HAL_OTBN_P521_ResetIMEM(void)
{
    g_imem_loaded = 0;
}
