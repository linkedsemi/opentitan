/* Auto-generated from rsa_modexp_modes.rv32embed.o (.rodata.otbn.text). */
/* Do not edit manually. */
/*
 * Two ways to use this image:
 *  1. Replace the existing rsa_imem array in otbn_rsa.c directly. If that file
 *     already defines RSA_IMEM_SIZE as sizeof(rsa_imem), paste only the array.
 *  2. Add rsa_imem.c to the build and include this header instead.
 */
#ifndef RSA_IMEM_H
#define RSA_IMEM_H

#include <stdint.h>

#define RSA_IMEM_SIZE      1624U
#define RSA_IMEM_CHECKSUM  0x49dbea57U

extern const uint8_t rsa_imem[RSA_IMEM_SIZE];

#endif /* RSA_IMEM_H */
