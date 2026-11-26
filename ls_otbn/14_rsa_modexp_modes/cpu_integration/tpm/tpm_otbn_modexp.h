#ifndef TPM_OTBN_MODEXP_H
#define TPM_OTBN_MODEXP_H

/*
 * Drop-in modular exponentiation for the TCG TPM reference implementation.
 *
 * What this is:  a replacement for the big-number exponentiation primitive
 *                only. The TPM key-generation algorithm stays 100% untouched
 *                -- every DRBG draw, every candidate shaping step, every
 *                Miller-Rabin base draw and every primality decision still
 *                happens in the TPM software, in the same order, consuming
 *                the same random stream.
 * What this is not: a replacement for prime search. It cannot be, and it does
 *                not need to be: the result of z = b^m mod w is unique, so
 *                delegating that one operation cannot change a decision.
 *
 * Fallback contract: whenever OTBN cannot serve the request (unsupported
 * modulus size, OTBN busy, timeout, execution error), the call falls back to
 * the software ExtMath_ModExp() and returns its result. Enabling this can
 * therefore never change a generated key pair.
 */

#include "Tpm.h"

#ifdef __cplusplus
extern "C" {
#endif

/* out = base^exp mod mod, bit-identical to ExtMath_ModExp().
 * Returns TRUE on success (from either path). */
BOOL TpmOtbn_ModExp(bigVal *out, const bigVal *base,
                    const bigVal *exp, const bigVal *mod);

/* Runtime switch, mainly for A/B runs. Default: enabled. */
void TpmOtbn_ModExpSetEnabled(BOOL enabled);

typedef struct {
    UINT32 otbn_calls;   /* exponentiations served by OTBN */
    UINT32 fallbacks;    /* fell back to software */
    UINT32 last_error;   /* last negative errno reported by the OTBN path */
} TpmOtbn_ModExpStats;

void TpmOtbn_ModExpGetStats(TpmOtbn_ModExpStats *stats);
void TpmOtbn_ModExpResetStats(void);

#ifdef __cplusplus
}
#endif

#endif /* TPM_OTBN_MODEXP_H */
