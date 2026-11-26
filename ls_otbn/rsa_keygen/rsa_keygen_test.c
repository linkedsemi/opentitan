/* Standalone test for rsa_keygen */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "rsa_keygen_hal.h"

/* ======================================================================== */
/* Minimal HAL stub for host compilation (no real OTBN)                     */
/* Replace these with your chip-specific HAL implementation.                */
/* ======================================================================== */
static uint8_t s_otbn_imem[4096 * 4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{
    if (offset + len <= sizeof(s_otbn_imem)) {
        memcpy(&s_otbn_imem[offset], data, len);
    }
}

void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{
    if (offset + len <= sizeof(s_otbn_dmem)) {
        memcpy(&s_otbn_dmem[offset], data, len);
    }
}

void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{
    if (offset + len <= sizeof(s_otbn_dmem)) {
        memcpy(data, &s_otbn_dmem[offset], len);
    }
}

void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{
    if (offset + len <= sizeof(s_otbn_dmem)) {
        memset(&s_otbn_dmem[offset], val, len);
    }
}

void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{
    (void)cmd;
    printf("[STUB] OTBN execute (no real computation)\n");
}

/* ======================================================================== */
/* Simple test entry                                                        */
/* ======================================================================== */
int main(void)
{
    uint8_t n2048[256] = {0};
    uint8_t d2048[256] = {0};
    uint8_t p2048[128] = {0};
    uint8_t q2048[128] = {0};

    printf("========================================\n");
    printf("rsa_keygen Standalone Test\n");
    printf("========================================\n");
    printf("IMEM size: %u bytes\n", (unsigned)g_rsa_keygen_imem_size);
    printf("DMEM size: %u bytes\n", (unsigned)g_rsa_keygen_dmem_size);
    printf("DMEM total: %u bytes\n", (unsigned)RSA_KEYGEN_DMEM_TOTAL);

    /* This only exercises the HAL data paths on the host; real OTBN
     * execution requires a chip-specific HAL. */
    HAL_OTBN_RSA_KeyFromCofactor_2048_Polling(n2048, n2048 /* dummy cofactor */,
                                              n2048, d2048);
    HAL_OTBN_RSA_CheckPrime_2048_Polling(p2048);
    HAL_OTBN_RSA_KeyFromPQ_2048_Polling(p2048, q2048, n2048, d2048);

    printf("\nNOTE: This is a compilation/structural test only.\n");
    printf("      Real OTBN execution requires chip-specific HAL.\n");
    return 0;
}
