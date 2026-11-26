/* Auto-generated HAL implementation for rsa_keygen */
#include "rsa_keygen_hal.h"
#include "rsa_keygen_firmware.h"
#include <string.h>

static void rsa_keygen_setup_dmem(void)
{
    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_rsa_keygen_imem, g_rsa_keygen_imem_size);
    HAL_OTBN_DMEM_Set(0, 0, RSA_KEYGEN_DMEM_TOTAL);
    if (g_rsa_keygen_dmem_size > 0) {
        HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_rsa_keygen_dmem, g_rsa_keygen_dmem_size);
    }
}

static inline bool rsa_keygen_run(uint32_t mode)
{
    uint32_t mode_word = mode;
    rsa_keygen_setup_dmem();
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode_word, sizeof(uint32_t));
    HAL_OTBN_CMD_Write_Polling(1);
    return true;
}

/* -------------------- GEN mode -------------------- */

bool HAL_OTBN_RSA_GenKey_2048_Polling(uint8_t *n, uint8_t *d)
{
    if (n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_run(RSA_KEYGEN_MODE_GEN_RSA_2048);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_2048_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_2048_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_GenKey_3072_Polling(uint8_t *n, uint8_t *d)
{
    if (n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_run(RSA_KEYGEN_MODE_GEN_RSA_3072);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_3072_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_3072_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_GenKey_4096_Polling(uint8_t *n, uint8_t *d)
{
    if (n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_run(RSA_KEYGEN_MODE_GEN_RSA_4096);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_4096_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_4096_NBYTES);
    return true;
}

/* -------------------- COFACTOR mode -------------------- */

bool HAL_OTBN_RSA_KeyFromCofactor_2048_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d)
{
    if (n == NULL || cofactor == NULL || out_n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_COFACTOR_RSA_2048;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_N_OFFSET, (const uint32_t *)n, RSA_KEYGEN_RSA_2048_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_COFACTOR_OFFSET, (const uint32_t *)cofactor,
                        RSA_KEYGEN_RSA_2048_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)out_n, RSA_KEYGEN_RSA_2048_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_2048_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_KeyFromCofactor_3072_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d)
{
    if (n == NULL || cofactor == NULL || out_n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_COFACTOR_RSA_3072;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_N_OFFSET, (const uint32_t *)n, RSA_KEYGEN_RSA_3072_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_COFACTOR_OFFSET, (const uint32_t *)cofactor,
                        RSA_KEYGEN_RSA_3072_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)out_n, RSA_KEYGEN_RSA_3072_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_3072_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_KeyFromCofactor_4096_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d)
{
    if (n == NULL || cofactor == NULL || out_n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_COFACTOR_RSA_4096;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_N_OFFSET, (const uint32_t *)n, RSA_KEYGEN_RSA_4096_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_COFACTOR_OFFSET, (const uint32_t *)cofactor,
                        RSA_KEYGEN_RSA_4096_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)out_n, RSA_KEYGEN_RSA_4096_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_4096_NBYTES);
    return true;
}

/* -------------------- CHECK_PRIME mode -------------------- */

bool HAL_OTBN_RSA_CheckPrime_2048_Polling(const uint8_t *candidate)
{
    if (candidate == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_CHECK_PRIME_RSA_2048;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)candidate,
                        RSA_KEYGEN_RSA_2048_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    uint32_t status = RSA_KEYGEN_PRIME_FAIL;
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_STATUS_OFFSET, &status, sizeof(uint32_t));
    return (status == RSA_KEYGEN_PRIME_PASS);
}

bool HAL_OTBN_RSA_CheckPrime_3072_Polling(const uint8_t *candidate)
{
    if (candidate == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_CHECK_PRIME_RSA_3072;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)candidate,
                        RSA_KEYGEN_RSA_3072_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    uint32_t status = RSA_KEYGEN_PRIME_FAIL;
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_STATUS_OFFSET, &status, sizeof(uint32_t));
    return (status == RSA_KEYGEN_PRIME_PASS);
}

bool HAL_OTBN_RSA_CheckPrime_4096_Polling(const uint8_t *candidate)
{
    if (candidate == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_CHECK_PRIME_RSA_4096;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)candidate,
                        RSA_KEYGEN_RSA_4096_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    uint32_t status = RSA_KEYGEN_PRIME_FAIL;
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_STATUS_OFFSET, &status, sizeof(uint32_t));
    return (status == RSA_KEYGEN_PRIME_PASS);
}

/* -------------------- KEY_FROM_PQ mode -------------------- */

bool HAL_OTBN_RSA_KeyFromPQ_2048_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d)
{
    if (p == NULL || q == NULL || n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_2048;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)p,
                        RSA_KEYGEN_RSA_2048_PRIME_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_Q_OFFSET, (const uint32_t *)q,
                        RSA_KEYGEN_RSA_2048_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_2048_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_2048_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_KeyFromPQ_3072_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d)
{
    if (p == NULL || q == NULL || n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_3072;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)p,
                        RSA_KEYGEN_RSA_3072_PRIME_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_Q_OFFSET, (const uint32_t *)q,
                        RSA_KEYGEN_RSA_3072_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_3072_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_3072_NBYTES);
    return true;
}

bool HAL_OTBN_RSA_KeyFromPQ_4096_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d)
{
    if (p == NULL || q == NULL || n == NULL || d == NULL) {
        return false;
    }
    rsa_keygen_setup_dmem();

    uint32_t mode = RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_4096;
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_P_OFFSET, (const uint32_t *)p,
                        RSA_KEYGEN_RSA_4096_PRIME_NBYTES);
    HAL_OTBN_DMEM_Write(RSA_KEYGEN_RSA_Q_OFFSET, (const uint32_t *)q,
                        RSA_KEYGEN_RSA_4096_PRIME_NBYTES);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_N_OFFSET, (uint32_t *)n, RSA_KEYGEN_RSA_4096_NBYTES);
    HAL_OTBN_DMEM_Read(RSA_KEYGEN_RSA_D_OFFSET, (uint32_t *)d, RSA_KEYGEN_RSA_4096_NBYTES);
    return true;
}
