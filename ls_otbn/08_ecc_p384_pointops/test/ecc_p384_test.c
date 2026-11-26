/* Standalone test for ecc_p384 */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p384_firmware.h"
#include "ecc_p384_hal.h"

/* ======================================================================== */
/* Minimal HAL stub for host compilation (no real OTBN)                     */
/* Replace these with your chip-specific HAL implementation.                */
/* ======================================================================== */
static uint8_t s_otbn_imem[4096*4];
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
    printf("========================================\n");
    printf("ecc_p384 Standalone Test\n");
    printf("========================================\n");
    printf("IMEM size: %u bytes\n", (unsigned)ECC_P384_IMEM_SIZE);
    printf("DMEM size: %u bytes\n", (unsigned)ECC_P384_DMEM_SIZE);
    printf("DMEM total: %u bytes\n", (unsigned)ECC_P384_DMEM_TOTAL);
    printf("\nNOTE: This is a compilation/structural test only.\n");
    printf("      Real OTBN execution requires chip-specific HAL.\n");
    return 0;
}
