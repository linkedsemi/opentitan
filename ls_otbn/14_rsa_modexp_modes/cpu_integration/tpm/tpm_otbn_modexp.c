/*
 * Copyright (c) 2026 LinkedSemi
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "tpm_otbn_modexp.h"

/* Byte-level, big-endian, context-free modexp implemented on the local OTBN.
 * Lives in the Zephyr tree:
 *   zephyr/soc/linkedsemi/lsqsh/otbn/include/mbedtls_otbn_rsa_mbox.h
 *   (declared there for the delegation server; it is the only context-free
 *    caller so far -- TPM code is welcome to become the second one.)
 */
#include "mbedtls_otbn_rsa_mbox.h"

/* The OTBN modexp firmware serves 128 / 192 / 256 / 384 / 512-byte moduli
 * (run_rsa_modexp.s maps them to 4 / 6 / 8 / 12 / 16 limbs). 128 and 192
 * cover the Miller-Rabin rounds on a 1024/1536-bit prime candidate.
 */
#define OTBN_MOD_BYTES_MIN   128
#define OTBN_MOD_BYTES_MAX   512

/* TPM2B layout differs between reference revisions: in the TCG reference tree
 * the { size, buffer } pair sits inside the union member 'b'. If your tree
 * exposes it directly, only these two macros need adjusting. */
#define TBUF(p)   ((p)->b.buffer)
#define TSIZE(p)  ((p)->b.size)
#define T2B(p)    (&(p)->b)

TPM2B_TYPE(MODEXP_OPERAND, (MAX_RSA_KEY_BITS / 8));

static TPM2B_MODEXP_OPERAND s_base;
static TPM2B_MODEXP_OPERAND s_exp;
static TPM2B_MODEXP_OPERAND s_mod;
static TPM2B_MODEXP_OPERAND s_out;

static BOOL s_enabled = TRUE;
static TpmOtbn_ModExpStats s_stats;

void TpmOtbn_ModExpSetEnabled(BOOL enabled)
{
    s_enabled = enabled;
}

void TpmOtbn_ModExpGetStats(TpmOtbn_ModExpStats *stats)
{
    if (stats != 0) {
        *stats = s_stats;
    }
}

void TpmOtbn_ModExpResetStats(void)
{
    MemorySet(&s_stats, 0, sizeof(s_stats));
}

/* Clear the working buffers: the exponent may be the private exponent d and
 * the base/output may be key material. */
static void TpmOtbn_ClearOperands(void)
{
    MemorySet(&s_base, 0, sizeof(s_base));
    MemorySet(&s_exp, 0, sizeof(s_exp));
    MemorySet(&s_mod, 0, sizeof(s_mod));
    MemorySet(&s_out, 0, sizeof(s_out));
}

BOOL TpmOtbn_ModExp(bigVal *out, const bigVal *base,
                    const bigVal *exp, const bigVal *mod)
{
    NUMBYTES nbytes;
    int ret;

    if (!s_enabled) {
        goto software;
    }

    /* The modulus size decides everything: the OTBN wrapper needs all three
     * operands widened to exactly that many bytes. */
    nbytes = (NUMBYTES)BITS_TO_BYTES((UINT32)ExtMath_MostSigBitNum(mod));
    if (nbytes < OTBN_MOD_BYTES_MIN || nbytes > OTBN_MOD_BYTES_MAX) {
        goto software;                       /* e.g. a 128-byte prime */
    }

    if (!TpmMath_IntTo2B(base, T2B(s_base), nbytes) ||
        !TpmMath_IntTo2B(exp, T2B(s_exp), nbytes) ||
        !TpmMath_IntTo2B(mod, T2B(s_mod), nbytes)) {
        goto software;
    }

    /* is_public = TRUE is safe for every exponent here: the wrapper only takes
     * its F4 shortcut when the exponent really is 65537, and is otherwise the
     * same generic mode. */
    ret = mbedtls_ls_otbn_rsa_modexp(TBUF(s_base), TBUF(s_out),
                                     TBUF(s_exp), TBUF(s_mod),
                                     nbytes, TRUE);
    if (ret == 0) {
        TSIZE(s_out) = (UINT16)nbytes;
        if (TpmMath_2BToInt(T2B(s_out), out)) {
            s_stats.otbn_calls++;
            TpmOtbn_ClearOperands();
            return TRUE;
        }
    }

    s_stats.last_error = (UINT32)ret;

software:
    s_stats.fallbacks++;
    TpmOtbn_ClearOperands();
    return ExtMath_ModExp(out, base, exp, mod);
}
