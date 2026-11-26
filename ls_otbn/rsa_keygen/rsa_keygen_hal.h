/* Auto-generated HAL for rsa_keygen */
#ifndef RSA_KEYGEN_HAL_H
#define RSA_KEYGEN_HAL_H

#include <stdint.h>
#include <stdbool.h>

/* Operation modes (must match main.s) */
#define RSA_KEYGEN_MODE_GEN_RSA_2048        (0x137U)
#define RSA_KEYGEN_MODE_GEN_RSA_3072        (0x4e5U)
#define RSA_KEYGEN_MODE_GEN_RSA_4096        (0x63aU)
#define RSA_KEYGEN_MODE_COFACTOR_RSA_2048   (0x34eU)
#define RSA_KEYGEN_MODE_COFACTOR_RSA_3072   (0x0dbU)
#define RSA_KEYGEN_MODE_COFACTOR_RSA_4096   (0x794U)
#define RSA_KEYGEN_MODE_CHECK_PRIME_RSA_2048 (0x48eU)
#define RSA_KEYGEN_MODE_CHECK_PRIME_RSA_3072 (0x018U)
#define RSA_KEYGEN_MODE_CHECK_PRIME_RSA_4096 (0x442U)
#define RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_2048 (0x3aaU)
#define RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_3072 (0x005U)
#define RSA_KEYGEN_MODE_KEY_FROM_PQ_RSA_4096 (0x3fdU)

/* DMEM layout offsets (from ELF symbol table) */
#define RSA_KEYGEN_MODE_OFFSET          (0x720U)
#define RSA_KEYGEN_STATUS_OFFSET        (0x740U)
#define RSA_KEYGEN_RSA_N_OFFSET         (0x000U)
#define RSA_KEYGEN_RSA_D_OFFSET         (0x200U)
#define RSA_KEYGEN_RSA_COFACTOR_OFFSET  (0x400U)
#define RSA_KEYGEN_RSA_P_OFFSET         (0x000U)  /* alias of rsa_n during check_prime/key_from_pq */
#define RSA_KEYGEN_RSA_Q_OFFSET         (0x200U)  /* alias of rsa_d during key_from_pq */

/* CHECK_PRIME result values */
#define RSA_KEYGEN_PRIME_PASS           (0xFFFFFFFFU)
#define RSA_KEYGEN_PRIME_FAIL           (0x00000000U)

/* Key sizes */
#define RSA_KEYGEN_RSA_2048_NBYTES      (256U)
#define RSA_KEYGEN_RSA_3072_NBYTES      (384U)
#define RSA_KEYGEN_RSA_4096_NBYTES      (512U)

#define RSA_KEYGEN_RSA_2048_PRIME_NBYTES (128U)
#define RSA_KEYGEN_RSA_3072_PRIME_NBYTES (192U)
#define RSA_KEYGEN_RSA_4096_PRIME_NBYTES (256U)

#define RSA_KEYGEN_DMEM_TOTAL           (0x760U)

/* External firmware data (see rsa_keygen_firmware.h) */
extern const uint8_t g_rsa_keygen_imem[];
extern const uint32_t g_rsa_keygen_imem_size;
extern const uint8_t g_rsa_keygen_dmem[];
extern const uint32_t g_rsa_keygen_dmem_size;

/* Chip HAL functions (provided by target platform) */
extern void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len);
extern void HAL_OTBN_CMD_Write_Polling(uint32_t cmd);

/* APIs
 *
 * All buffers must be little-endian and sized according to the RSA bit width.
 * n/d buffers are RSA_KEYGEN_RSA_XXXX_NBYTES bytes.
 * cofactor buffer is RSA_KEYGEN_RSA_XXXX_PRIME_NBYTES bytes.
 */

/* Generate a fresh RSA key pair (uses OTBN internal RND/URND). */
bool HAL_OTBN_RSA_GenKey_2048_Polling(uint8_t *n, uint8_t *d);
bool HAL_OTBN_RSA_GenKey_3072_Polling(uint8_t *n, uint8_t *d);
bool HAL_OTBN_RSA_GenKey_4096_Polling(uint8_t *n, uint8_t *d);

/* Derive private exponent from modulus n and one prime factor (p or q). */
bool HAL_OTBN_RSA_KeyFromCofactor_2048_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d);
bool HAL_OTBN_RSA_KeyFromCofactor_3072_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d);
bool HAL_OTBN_RSA_KeyFromCofactor_4096_Polling(const uint8_t *n,
                                               const uint8_t *cofactor,
                                               uint8_t *out_n, uint8_t *d);

/* Check a single candidate prime supplied by the host.
 * Returns true if OTBN reports the candidate is probably prime. */
bool HAL_OTBN_RSA_CheckPrime_2048_Polling(const uint8_t *candidate);
bool HAL_OTBN_RSA_CheckPrime_3072_Polling(const uint8_t *candidate);
bool HAL_OTBN_RSA_CheckPrime_4096_Polling(const uint8_t *candidate);

/* Derive (n, d) from host-supplied primes p and q.
 * p/q buffers are RSA_KEYGEN_RSA_XXXX_PRIME_NBYTES bytes.
 * n/d buffers are RSA_KEYGEN_RSA_XXXX_NBYTES bytes. */
bool HAL_OTBN_RSA_KeyFromPQ_2048_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d);
bool HAL_OTBN_RSA_KeyFromPQ_3072_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d);
bool HAL_OTBN_RSA_KeyFromPQ_4096_Polling(const uint8_t *p, const uint8_t *q,
                                         uint8_t *n, uint8_t *d);

#endif /* RSA_KEYGEN_HAL_H */
