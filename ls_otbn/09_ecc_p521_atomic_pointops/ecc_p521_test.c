/**
 * @file ecc_p521_test.c
 * @brief Standalone P-521 ECC test for real OTBN hardware.
 *
 * This test exercises the HAL_OTBN_P521_* APIs on actual hardware.
 * Implement the HAL_OTBN_* functions for your target platform.
 */

#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "ecc_p521_hal.h"

/* Test vectors */
static const uint8_t k_one[66] = { 0x01 };
static const uint8_t k_two[66] = { 0x02 };
static const uint8_t k_three[66] = { 0x03 };

/* Expected 2G affine coordinates (66 bytes LE) */
static const uint8_t exp_2g_x[66] = {
    0xbe,0x95,0xab,0xb3,0x83,0xc2,0xcd,0xb6, 0xcd,0x74,0x94,0xae,0x3f,0x33,0xa6,0x71,
    0x4f,0x37,0x6a,0x6a,0x7f,0xd5,0x57,0xbd, 0xf8,0x14,0x48,0x91,0x1b,0x29,0x82,0xfa,
    0xb7,0x7f,0xa2,0xbb,0x22,0xfd,0xcf,0x39, 0x44,0x0a,0x11,0x50,0x5c,0x1c,0x6f,0x8a,
    0x58,0x4d,0x78,0x8f,0xa1,0x16,0x56,0x58, 0x77,0x26,0x08,0x09,0xcf,0x91,0xa9,0xbe,
    0x5e,0x00
};

static int bytes_eq(const uint8_t *a, const uint8_t *b, int len)
{
    for (int i = 0; i < len; i++) {
        if (a[i] != b[i]) return 0;
    }
    return 1;
}

static void print_hex(const char *label, const uint8_t *data, int len)
{
    printf("%s = ", label);
    for (int i = len - 1; i >= 0; i--) {
        printf("%02x", data[i]);
    }
    printf("\n");
}

int main(void)
{
    int passed = 0, failed = 0;
    uint8_t rx[66], ry[66];

    printf("========================================\n");
    printf("P-521 ECC OTBN Hardware Test\n");
    printf("========================================\n\n");

    /* Test 1: BaseMult 1*G = G */
    printf("Test 1: BaseMult 1*G = G\n");
    memset(rx, 0, 66);
    memset(ry, 0, 66);
    HAL_OTBN_P521_BaseMult_Polling(k_one, rx, ry);
    if (bytes_eq(rx, p521_gx, 66) && bytes_eq(ry, p521_gy, 66)) {
        printf("  [PASS]\n");
        passed++;
    } else {
        printf("  [FAIL]\n");
        print_hex("  Rx", rx, 66);
        print_hex("  Ry", ry, 66);
        failed++;
    }

    /* Test 2: BaseMult 2*G */
    printf("Test 2: BaseMult 2*G\n");
    memset(rx, 0, 66);
    memset(ry, 0, 66);
    HAL_OTBN_P521_BaseMult_Polling(k_two, rx, ry);
    if (bytes_eq(rx, exp_2g_x, 66)) {
        printf("  [PASS]\n");
        passed++;
    } else {
        printf("  [FAIL]\n");
        print_hex("  Rx", rx, 66);
        print_hex("  Expected", exp_2g_x, 66);
        failed++;
    }

    /* Test 3: PointAdd G + 2G = 3G (using BaseMult to get 2G) */
    printf("Test 3: PointAdd G + 2G = 3G\n");
    uint8_t g2x[66], g2y[66];
    HAL_OTBN_P521_BaseMult_Polling(k_two, g2x, g2y);
    memset(rx, 0, 66);
    memset(ry, 0, 66);
    HAL_OTBN_P521_PointAdd_Polling(p521_gx, p521_gy, g2x, g2y, rx, ry);

    uint8_t g3x[66], g3y[66];
    HAL_OTBN_P521_BaseMult_Polling(k_three, g3x, g3y);
    if (bytes_eq(rx, g3x, 66) && bytes_eq(ry, g3y, 66)) {
        printf("  [PASS]\n");
        passed++;
    } else {
        printf("  [FAIL]\n");
        print_hex("  Rx", rx, 66);
        print_hex("  Expected", g3x, 66);
        failed++;
    }

    printf("\n========================================\n");
    printf("Results: %d passed, %d failed\n", passed, failed);
    printf("========================================\n");

    return failed > 0 ? 1 : 0;
}
