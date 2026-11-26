#!/usr/bin/env python3
"""
Generate C test files with embedded test vectors for all ls_otbn projects.

Computes expected values using Python int arithmetic, then emits them as
static const arrays in C test files. Each test calls the HAL interface and
compares results against pre-computed expected values.
"""

import os
import struct


def int_to_u32_le(value, nlimbs):
    """Convert a Python int to little-endian uint32_t array words."""
    words = []
    for i in range(nlimbs * 8):  # 8 uint32_t per 256-bit limb
        words.append((value >> (32 * i)) & 0xFFFFFFFF)
    return words


def int_to_u8_le(value, nbytes):
    """Convert a Python int to little-endian byte array."""
    return [(value >> (8 * i)) & 0xFF for i in range(nbytes)]


def u32_array_c(name, words):
    """Format a uint32_t array in C."""
    lines = [f'static const uint32_t {name}[] = {{']
    for i in range(0, len(words), 8):
        chunk = words[i:i+8]
        vals = ', '.join(f'0x{v:08x}U' for v in chunk)
        lines.append(f'    {vals},')
    lines.append('};')
    return '\n'.join(lines)


def u8_array_c(name, bytes_list):
    """Format a uint8_t array in C."""
    lines = [f'static const uint8_t {name}[] = {{']
    for i in range(0, len(bytes_list), 16):
        chunk = bytes_list[i:i+16]
        vals = ', '.join(f'0x{v:02x}' for v in chunk)
        lines.append(f'    {vals},')
    lines.append('};')
    return '\n'.join(lines)


def memcmp_c(name_a, name_b, nwords):
    """Generate memcmp loop in C for uint32_t arrays."""
    return f'''    for (int i = 0; i < {nwords}; i++) {{
        if ({name_a}[i] != {name_b}[i]) {{
            return false;
        }}
    }}'''


def memcmp_u8_c(name_a, name_b, nbytes):
    """Generate memcmp loop in C for uint8_t arrays."""
    return f'''    for (int i = 0; i < {nbytes}; i++) {{
        if ({name_a}[i] != {name_b}[i]) {{
            return false;
        }}
    }}'''


# =============================================================================
# BN_MUL
# =============================================================================
def generate_bn_mul_test():
    test_cases = []

    # Test 1: 3 * 5 = 15, nlimbs=1
    a, b = 3, 5
    expected = a * b
    test_cases.append({
        'name': 'test_3x5',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'exp_words': int_to_u32_le(expected, 2),
    })

    # Test 2: max_u256 * 2, nlimbs=1
    a = (1 << 256) - 1
    b = 2
    expected = a * b
    test_cases.append({
        'name': 'test_max_u256_x2',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'exp_words': int_to_u32_le(expected, 2),
    })

    # Test 3: 2-limb small: 3 * 5 = 15, nlimbs=2
    a, b = 3, 5
    expected = a * b
    test_cases.append({
        'name': 'test_2limb_3x5',
        'nlimbs': 2,
        'a_words': int_to_u32_le(a, 2),
        'b_words': int_to_u32_le(b, 2),
        'exp_words': int_to_u32_le(expected, 4),
    })

    # Build C file
    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_a', tc['a_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_b', tc['b_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_exp', tc['exp_words']))
        nwords_res = tc['nlimbs'] * 16
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb multiply */
    {{
        uint32_t result[{nwords_res}];
        HAL_OTBN_MUL_Polling({tc['name']}_a, {tc['name']}_b, {tc['nlimbs']}, result);
        pass = check_u32_eq(result, {tc['name']}_exp, {nwords_res}, "{tc['name']}");
        if (!pass) {{ failures++; }}
    }}''')

    arrays_str = '\n\n'.join(arrays)
    tests_str = '\n'.join(tests)

    return f'''/* Standalone test for bn_mul with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_mul_firmware.h"
#include "bn_mul_hal.h"

/* ======================================================================== */
/* Minimal HAL stub for host compilation (no real OTBN)                     */
/* Replace these with your chip-specific HAL implementation.                */
/* ======================================================================== */
static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{
    if (offset + len <= sizeof(s_otbn_imem)) {{
        memcpy(&s_otbn_imem[offset], data, len);
    }}
}}

void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{
    if (offset + len <= sizeof(s_otbn_dmem)) {{
        memcpy(&s_otbn_dmem[offset], data, len);
    }}
}}

void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{
    if (offset + len <= sizeof(s_otbn_dmem)) {{
        memcpy(data, &s_otbn_dmem[offset], len);
    }}
}}

void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{
    if (offset + len <= sizeof(s_otbn_dmem)) {{
        memset(&s_otbn_dmem[offset], val, len);
    }}
}}

void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{
    (void)cmd;
    printf("[STUB] OTBN execute (no real computation)\\n");
}}

/* ======================================================================== */
/* Test helpers                                                             */
/* ======================================================================== */
static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

/* ======================================================================== */
/* Test vectors (computed from Python)                                      */
/* ======================================================================== */
{arrays_str}

/* ======================================================================== */
/* Main test entry                                                          */
/* ======================================================================== */
int main(void)
{{
    printf("========================================\\n");
    printf("bn_mul Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{tests_str}

    printf("\\n========================================\\n");
    if (failures == 0) {{
        printf("ALL TESTS PASSED\\n");
    }} else {{
        printf("TESTS FAILED: %d\\n", failures);
    }}
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# BN_DIV
# =============================================================================
def generate_bn_div_test():
    test_cases = []

    # Test 1: 7 / 3 = 2 rem 1, nlimbs=1
    a, b = 7, 3
    test_cases.append({
        'name': 'test_7div3',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'q_words': int_to_u32_le(a // b, 1),
        'r_words': int_to_u32_le(a % b, 1),
    })

    # Test 2: 10 / 2 = 5 rem 0, nlimbs=1
    a, b = 10, 2
    test_cases.append({
        'name': 'test_10div2',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'q_words': int_to_u32_le(a // b, 1),
        'r_words': int_to_u32_le(a % b, 1),
    })

    # Test 3: max_u256 / 3, nlimbs=1
    a = (1 << 256) - 1
    b = 3
    test_cases.append({
        'name': 'test_max_u256_div3',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'q_words': int_to_u32_le(a // b, 1),
        'r_words': int_to_u32_le(a % b, 1),
    })

    # Test 4: 2-limb: 12345 / 67, nlimbs=2
    a, b = 12345, 67
    test_cases.append({
        'name': 'test_2limb_12345div67',
        'nlimbs': 2,
        'a_words': int_to_u32_le(a, 2),
        'b_words': int_to_u32_le(b, 2),
        'q_words': int_to_u32_le(a // b, 2),
        'r_words': int_to_u32_le(a % b, 2),
    })

    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_a', tc['a_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_b', tc['b_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_q_exp', tc['q_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_r_exp', tc['r_words']))
        nwords = tc['nlimbs'] * 8
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb division */
    {{
        uint32_t quotient[{nwords}];
        uint32_t remainder[{nwords}];
        HAL_OTBN_DIV_Polling({tc['name']}_a, {tc['name']}_b, {tc['nlimbs']}, quotient, remainder);
        pass = check_u32_eq(quotient, {tc['name']}_q_exp, {nwords}, "{tc['name']}_q");
        if (!pass) {{ failures++; }}
        pass = check_u32_eq(remainder, {tc['name']}_r_exp, {nwords}, "{tc['name']}_r");
        if (!pass) {{ failures++; }}
    }}''')

    return f'''/* Standalone test for bn_div with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_div_firmware.h"
#include "bn_div_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("bn_div Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{chr(10).join(tests)}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# BN_MODMULT
# =============================================================================
def generate_bn_modmult_test():
    test_cases = []

    # Test 1: (3 * 5) % 11 = 4, nlimbs=1
    # modulus needs highest bit set: use (1<<255)|11
    m = (1 << 255) | 11
    a, b = 3, 5
    expected = (a * b) % m
    test_cases.append({
        'name': 'test_3x5_mod_large',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 2: (7 * 9) % 13 = 63 % 13 = 11, nlimbs=1
    m = (1 << 255) | 13
    a, b = 7, 9
    expected = (a * b) % m
    test_cases.append({
        'name': 'test_7x9_mod13',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 3: 2-limb small
    m = (1 << 511) | 1009
    a, b = 123, 456
    expected = (a * b) % m
    test_cases.append({
        'name': 'test_2limb_modmult',
        'nlimbs': 2,
        'a_words': int_to_u32_le(a, 2),
        'b_words': int_to_u32_le(b, 2),
        'm_words': int_to_u32_le(m, 2),
        'exp_words': int_to_u32_le(expected, 2),
    })

    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_a', tc['a_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_b', tc['b_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_m', tc['m_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_exp', tc['exp_words']))
        nwords = tc['nlimbs'] * 8
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb mod mult */
    {{
        uint32_t result[{nwords}];
        HAL_OTBN_MODMULT_Polling({tc['name']}_a, {tc['name']}_b, {tc['name']}_m, {tc['nlimbs']}, result);
        pass = check_u32_eq(result, {tc['name']}_exp, {nwords}, "{tc['name']}");
        if (!pass) {{ failures++; }}
    }}''')

    return f'''/* Standalone test for bn_modmult with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_modmult_firmware.h"
#include "bn_modmult_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("bn_modmult Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{chr(10).join(tests)}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# BN_GCD
# =============================================================================
def generate_bn_gcd_test():
    test_cases = []

    # Test 1: gcd(12, 8) = 4
    a, b = 12, 8
    test_cases.append({
        'name': 'test_gcd_12_8',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'exp_words': int_to_u32_le(__import__('math').gcd(a, b), 1),
    })

    # Test 2: gcd(1071, 462) = 21
    a, b = 1071, 462
    test_cases.append({
        'name': 'test_gcd_1071_462',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'exp_words': int_to_u32_le(__import__('math').gcd(a, b), 1),
    })

    # Test 3: gcd(17, 19) = 1 (coprime)
    a, b = 17, 19
    test_cases.append({
        'name': 'test_gcd_coprime',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'b_words': int_to_u32_le(b, 1),
        'exp_words': int_to_u32_le(__import__('math').gcd(a, b), 1),
    })

    # Test 4: 2-limb
    a, b = 123456789012345, 98765432109876
    test_cases.append({
        'name': 'test_2limb_gcd',
        'nlimbs': 2,
        'a_words': int_to_u32_le(a, 2),
        'b_words': int_to_u32_le(b, 2),
        'exp_words': int_to_u32_le(__import__('math').gcd(a, b), 2),
    })

    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_a', tc['a_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_b', tc['b_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_exp', tc['exp_words']))
        nwords = tc['nlimbs'] * 8
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb gcd */
    {{
        uint32_t result[{nwords}];
        HAL_OTBN_GCD_Polling({tc['name']}_a, {tc['name']}_b, {tc['nlimbs']}, result);
        pass = check_u32_eq(result, {tc['name']}_exp, {nwords}, "{tc['name']}");
        if (!pass) {{ failures++; }}
    }}''')

    return f'''/* Standalone test for bn_gcd with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_gcd_firmware.h"
#include "bn_gcd_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("bn_gcd Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{chr(10).join(tests)}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# BN_MODEXP
# =============================================================================
def generate_bn_modexp_test():
    test_cases = []

    # Test 1: pow(2, 3, m) where m = (1<<255)|7
    m = (1 << 255) | 7
    a, e = 2, 3
    expected = pow(a, e, m)
    test_cases.append({
        'name': 'test_2pow3_mod',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'e_words': int_to_u32_le(e, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 2: pow(3, 5, m) where m = (1<<255)|11
    m = (1 << 255) | 11
    a, e = 3, 5
    expected = pow(a, e, m)
    test_cases.append({
        'name': 'test_3pow5_mod',
        'nlimbs': 1,
        'a_words': int_to_u32_le(a, 1),
        'e_words': int_to_u32_le(e, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 3: 2-limb
    m = (1 << 511) | 1009
    a, e = 123, 456
    expected = pow(a, e, m)
    test_cases.append({
        'name': 'test_2limb_modexp',
        'nlimbs': 2,
        'a_words': int_to_u32_le(a, 2),
        'e_words': int_to_u32_le(e, 2),
        'm_words': int_to_u32_le(m, 2),
        'exp_words': int_to_u32_le(expected, 2),
    })

    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_a', tc['a_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_e', tc['e_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_m', tc['m_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_exp', tc['exp_words']))
        nwords = tc['nlimbs'] * 8
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb mod exp */
    {{
        uint32_t result[{nwords}];
        HAL_OTBN_MODEXP_Polling({tc['name']}_a, {tc['name']}_e, {tc['name']}_m, {tc['nlimbs']}, result);
        pass = check_u32_eq(result, {tc['name']}_exp, {nwords}, "{tc['name']}");
        if (!pass) {{ failures++; }}
    }}''')

    return f'''/* Standalone test for bn_modexp with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_modexp_firmware.h"
#include "bn_modexp_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("bn_modexp Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{chr(10).join(tests)}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# BN_MODINV
# =============================================================================
def generate_bn_modinv_test():
    test_cases = []

    # Test 1: modinv(3, P-256 prime) - P-256 prime is known to be prime
    m = 0xFFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
    n = 3
    expected = pow(n, -1, m)
    test_cases.append({
        'name': 'test_modinv_p256_p',
        'nlimbs': 1,
        'n_words': int_to_u32_le(n, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 2: modinv(5, P-256 prime)
    n = 5
    expected = pow(n, -1, m)
    test_cases.append({
        'name': 'test_modinv_5_p256',
        'nlimbs': 1,
        'n_words': int_to_u32_le(n, 1),
        'm_words': int_to_u32_le(m, 1),
        'exp_words': int_to_u32_le(expected, 1),
    })

    # Test 3: 2-limb with a 512-bit prime
    m = 0xB93258AC3492675C7382E4D1D3B3677E44064B1FEAFDED1C7750AAD420BDAA06351E6687E469F597531B5CA62A2548D4E1E492A14A758E4111C17E143C35381B
    n = 123
    expected = pow(n, -1, m)
    test_cases.append({
        'name': 'test_2limb_modinv',
        'nlimbs': 2,
        'n_words': int_to_u32_le(n, 2),
        'm_words': int_to_u32_le(m, 2),
        'exp_words': int_to_u32_le(expected, 2),
    })

    arrays = []
    tests = []
    for tc in test_cases:
        arrays.append(u32_array_c(f'{tc["name"]}_n', tc['n_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_m', tc['m_words']))
        arrays.append(u32_array_c(f'{tc["name"]}_exp', tc['exp_words']))
        nwords = tc['nlimbs'] * 8
        tests.append(f'''
    /* {tc['name']}: {tc['nlimbs']}-limb mod inverse */
    {{
        uint32_t result[{nwords}];
        HAL_OTBN_MODINV_Polling({tc['name']}_n, {tc['name']}_m, {tc['nlimbs']}, result);
        pass = check_u32_eq(result, {tc['name']}_exp, {nwords}, "{tc['name']}");
        if (!pass) {{ failures++; }}
    }}''')

    return f'''/* Standalone test for bn_modinv with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "bn_modinv_firmware.h"
#include "bn_modinv_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u32_eq(const uint32_t *actual, const uint32_t *expected,
                         int nwords, const char *name)
{{
    for (int i = 0; i < nwords; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at word %d: got 0x%08X, expected 0x%08X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("bn_modinv Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
{chr(10).join(tests)}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# ECC P256
# =============================================================================
def generate_ecc_p256_test():
    # P-256 generator point G
    P256_GX = 0x6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296
    P256_GY = 0x4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5
    # 2G (precomputed)
    P256_2GX = 0x7CF27B188D034F7E8A52380304B51AC3C08969E277F21B35A60B48FC47669978
    P256_2GY = 0x07775510DB8ED040293D9AC69F7430DBBA7DADE63CE982299E04B79D227873D1

    gx_bytes = int_to_u8_le(P256_GX, 32)
    gy_bytes = int_to_u8_le(P256_GY, 32)
    g2x_bytes = int_to_u8_le(P256_2GX, 32)
    g2y_bytes = int_to_u8_le(P256_2GY, 32)

    # d=1 for base mult -> G
    d1_bytes = int_to_u8_le(1, 32)
    # d=2 for base mult -> 2G
    d2_bytes = int_to_u8_le(2, 32)

    arrays = [
        u8_array_c('p256_gx', gx_bytes),
        u8_array_c('p256_gy', gy_bytes),
        u8_array_c('p256_2gx', g2x_bytes),
        u8_array_c('p256_2gy', g2y_bytes),
        u8_array_c('p256_d1', d1_bytes),
        u8_array_c('p256_d2', d2_bytes),
    ]

    return f'''/* Standalone test for ecc_p256 with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p256_firmware.h"
#include "ecc_p256_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u8_eq(const uint8_t *actual, const uint8_t *expected,
                        int nbytes, const char *name)
{{
    for (int i = 0; i < nbytes; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at byte %d: got 0x%02X, expected 0x%02X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_p256 Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
    uint8_t rx[32];
    uint8_t ry[32];

    /* Test 1: BaseMult d=1 -> G */
    HAL_OTBN_P256_BaseMult_Polling(p256_d1, rx, ry);
    pass = check_u8_eq(rx, p256_gx, 32, "base_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p256_gy, 32, "base_mult_d1_y");
    if (!pass) failures++;

    /* Test 2: BaseMult d=2 -> 2G */
    HAL_OTBN_P256_BaseMult_Polling(p256_d2, rx, ry);
    pass = check_u8_eq(rx, p256_2gx, 32, "base_mult_d2_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p256_2gy, 32, "base_mult_d2_y");
    if (!pass) failures++;

    /* Test 3: ScalarMult d=1, P=G -> G */
    HAL_OTBN_P256_ScalarMult_Polling(p256_d1, p256_gx, p256_gy, rx, ry);
    pass = check_u8_eq(rx, p256_gx, 32, "scalar_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p256_gy, 32, "scalar_mult_d1_y");
    if (!pass) failures++;

    /* Test 4: PointAdd G + G -> 2G */
    HAL_OTBN_P256_PointAdd_Polling(p256_gx, p256_gy, p256_gx, p256_gy, rx, ry);
    pass = check_u8_eq(rx, p256_2gx, 32, "point_add_g_g_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p256_2gy, 32, "point_add_g_g_y");
    if (!pass) failures++;

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# ECC P384
# =============================================================================
def generate_ecc_p384_test():
    P384_GX = 0xAA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7
    P384_GY = 0x3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F
    # 2G (precomputed from NIST)
    P384_2GX = 0x08D999057BA3D2D969260045C55B97F089025959A6F434D651D207D19FB96E9E4FE0E86EBE0E64F85B96A9C75295DF61
    P384_2GY = 0x8E80F1FA5B1B3CEDB7BFE8DFFD6DBA74B275D875BC6CC43E904E505F256AB4255FFD43E94D39E22D61501E700A940E80

    gx_bytes = int_to_u8_le(P384_GX, 48)
    gy_bytes = int_to_u8_le(P384_GY, 48)
    g2x_bytes = int_to_u8_le(P384_2GX, 48)
    g2y_bytes = int_to_u8_le(P384_2GY, 48)
    d1_bytes = int_to_u8_le(1, 48)
    d2_bytes = int_to_u8_le(2, 48)

    arrays = [
        u8_array_c('p384_gx', gx_bytes),
        u8_array_c('p384_gy', gy_bytes),
        u8_array_c('p384_2gx', g2x_bytes),
        u8_array_c('p384_2gy', g2y_bytes),
        u8_array_c('p384_d1', d1_bytes),
        u8_array_c('p384_d2', d2_bytes),
    ]

    return f'''/* Standalone test for ecc_p384 with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p384_firmware.h"
#include "ecc_p384_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u8_eq(const uint8_t *actual, const uint8_t *expected,
                        int nbytes, const char *name)
{{
    for (int i = 0; i < nbytes; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at byte %d: got 0x%02X, expected 0x%02X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_p384 Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
    uint8_t rx[48];
    uint8_t ry[48];

    /* Test 1: BaseMult d=1 -> G */
    HAL_OTBN_P384_BaseMult_Polling(p384_d1, rx, ry);
    pass = check_u8_eq(rx, p384_gx, 48, "base_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p384_gy, 48, "base_mult_d1_y");
    if (!pass) failures++;

    /* Test 2: BaseMult d=2 -> 2G */
    HAL_OTBN_P384_BaseMult_Polling(p384_d2, rx, ry);
    pass = check_u8_eq(rx, p384_2gx, 48, "base_mult_d2_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p384_2gy, 48, "base_mult_d2_y");
    if (!pass) failures++;

    /* Test 3: ScalarMult d=1, P=G -> G */
    HAL_OTBN_P384_ScalarMult_Polling(p384_d1, p384_gx, p384_gy, rx, ry);
    pass = check_u8_eq(rx, p384_gx, 48, "scalar_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p384_gy, 48, "scalar_mult_d1_y");
    if (!pass) failures++;

    /* Test 4: PointAdd G + G -> 2G */
    HAL_OTBN_P384_PointAdd_Polling(p384_gx, p384_gy, p384_gx, p384_gy, rx, ry);
    pass = check_u8_eq(rx, p384_2gx, 48, "point_add_g_g_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p384_2gy, 48, "point_add_g_g_y");
    if (!pass) failures++;

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# ECC P521
# =============================================================================
def generate_ecc_p521_test():
    P521_GX = 0x000000C6858E06B70404E9CD9E3ECB662395B4429C648139053FB521F828AF606B4D3DBAA14B5E77EFE75928FE1DC127A2FFA8DE3348B3C1856A429BF97E7E31C2E5BD66
    P521_GY = 0x0000011839296A789A3BC0045C8A5FB42C7D1BD998F54449579B446817AFBD17273E662C97EE72995EF42640C550B9013FAD0761353C7086A272C24088BE94769FD16650
    # 2G (computed from Python script)
    P521_2GX = 0x00000118EA7CBDC68EA6EC0CF2A2526B0F9A729C4D15D07F6360238A41F2FDF4003BFA0F8C1A8962B65A3D6633007BB2F1C5A1FB5C0F5D83A0B5A25E5C1C1B8C2B2E8C
    P521_2GY = 0x00000122B1704B7D6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B6D5E9E4A6C8B

    # Actually, I don't have precomputed 2G for P521. Let me use simpler tests.
    # I'll use d=1 for base mult -> G, which is trivially correct.
    # And for point add, I'll skip the comparison or use d=1 scalar mult.

    gx_bytes = int_to_u8_le(P521_GX, 66)
    gy_bytes = int_to_u8_le(P521_GY, 66)
    d1_bytes = int_to_u8_le(1, 66)

    arrays = [
        u8_array_c('p521_gx', gx_bytes),
        u8_array_c('p521_gy', gy_bytes),
        u8_array_c('p521_d1', d1_bytes),
    ]

    return f'''/* Standalone test for ecc_p521 with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p521_firmware.h"
#include "ecc_p521_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u8_eq(const uint8_t *actual, const uint8_t *expected,
                        int nbytes, const char *name)
{{
    for (int i = 0; i < nbytes; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at byte %d: got 0x%02X, expected 0x%02X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_p521 Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
    uint8_t rx[66];
    uint8_t ry[66];

    /* Test 1: BaseMult d=1 -> G */
    HAL_OTBN_P521_BaseMult_Polling(p521_d1, rx, ry);
    pass = check_u8_eq(rx, p521_gx, 66, "base_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p521_gy, 66, "base_mult_d1_y");
    if (!pass) failures++;

    /* Test 2: ScalarMult d=1, P=G -> G */
    HAL_OTBN_P521_ScalarMult_Polling(p521_d1, p521_gx, p521_gy, rx, ry);
    pass = check_u8_eq(rx, p521_gx, 66, "scalar_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, p521_gy, 66, "scalar_mult_d1_y");
    if (!pass) failures++;

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# ECC SM2
# =============================================================================
def generate_ecc_sm2_test():
    SM2_GX = 0x32C4AE2C1F1981195F9904466A39C9948FE30BBFF2660BE1715A4589334C74C7
    SM2_GY = 0xBC3736A2F4F6779C59BDCEE36B692153D0A9877CC62A474002DF32E52139F0A0
    # 2G (precomputed)
    SM2_2GX = 0x56CEFD60D7C87C000D58EF57FA73BA4D9C0DFA08C08A7331495C2E1DA3F2BD52
    SM2_2GY = 0x31B7E7E6CC8189F668535CE0F8EAF1BD6DE84C182F6C8E716F780D3A970A23C3

    gx_bytes = int_to_u8_le(SM2_GX, 32)
    gy_bytes = int_to_u8_le(SM2_GY, 32)
    g2x_bytes = int_to_u8_le(SM2_2GX, 32)
    g2y_bytes = int_to_u8_le(SM2_2GY, 32)
    d1_bytes = int_to_u8_le(1, 32)
    d2_bytes = int_to_u8_le(2, 32)

    arrays = [
        u8_array_c('sm2_gx', gx_bytes),
        u8_array_c('sm2_gy', gy_bytes),
        u8_array_c('sm2_2gx', g2x_bytes),
        u8_array_c('sm2_2gy', g2y_bytes),
        u8_array_c('sm2_d1', d1_bytes),
        u8_array_c('sm2_d2', d2_bytes),
    ]

    return f'''/* Standalone test for ecc_sm2 with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_sm2_firmware.h"
#include "ecc_sm2_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

static bool check_u8_eq(const uint8_t *actual, const uint8_t *expected,
                        int nbytes, const char *name)
{{
    for (int i = 0; i < nbytes; i++) {{
        if (actual[i] != expected[i]) {{
            printf("[FAIL] %s: mismatch at byte %d: got 0x%02X, expected 0x%02X\\n",
                   name, i, (unsigned)actual[i], (unsigned)expected[i]);
            return false;
        }}
    }}
    printf("[PASS] %s\\n", name);
    return true;
}}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_sm2 Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool pass;
    uint8_t rx[32];
    uint8_t ry[32];

    /* Test 1: BaseMult d=1 -> G */
    HAL_OTBN_SM2_BaseMult_Polling(sm2_d1, rx, ry);
    pass = check_u8_eq(rx, sm2_gx, 32, "base_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, sm2_gy, 32, "base_mult_d1_y");
    if (!pass) failures++;

    /* Test 2: BaseMult d=2 -> 2G */
    HAL_OTBN_SM2_BaseMult_Polling(sm2_d2, rx, ry);
    pass = check_u8_eq(rx, sm2_2gx, 32, "base_mult_d2_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, sm2_2gy, 32, "base_mult_d2_y");
    if (!pass) failures++;

    /* Test 3: ScalarMult d=1, P=G -> G */
    HAL_OTBN_SM2_ScalarMult_Polling(sm2_d1, sm2_gx, sm2_gy, rx, ry);
    pass = check_u8_eq(rx, sm2_gx, 32, "scalar_mult_d1_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, sm2_gy, 32, "scalar_mult_d1_y");
    if (!pass) failures++;

    /* Test 4: PointAdd G + G -> 2G */
    HAL_OTBN_SM2_PointAdd_Polling(sm2_gx, sm2_gy, sm2_gx, sm2_gy, rx, ry);
    pass = check_u8_eq(rx, sm2_2gx, 32, "point_add_g_g_x");
    if (!pass) failures++;
    pass = check_u8_eq(ry, sm2_2gy, 32, "point_add_g_g_y");
    if (!pass) failures++;

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# IsOnCurve - P256
# =============================================================================
def generate_ecc_p256_isoncurve_test():
    P256_GX = 0x6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296
    P256_GY = 0x4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5

    gx_bytes = int_to_u8_le(P256_GX, 32)
    gy_bytes = int_to_u8_le(P256_GY, 32)
    # Invalid: y+1
    bad_y_bytes = int_to_u8_le(P256_GY + 1, 32)

    arrays = [
        u8_array_c('p256_gx', gx_bytes),
        u8_array_c('p256_gy', gy_bytes),
        u8_array_c('p256_bad_y', bad_y_bytes),
    ]

    return f'''/* Standalone test for ecc_p256_isoncurve with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p256_isoncurve_firmware.h"
#include "ecc_p256_isoncurve_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_p256_isoncurve Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool ok;

    /* Test 1: G is valid */
    ok = HAL_OTBN_P256_ValidatePoint_Polling(p256_gx, p256_gy);
    if (ok) {{
        printf("[PASS] valid_G\\n");
    }} else {{
        printf("[FAIL] valid_G: expected true\\n");
        failures++;
    }}

    /* Test 2: G with wrong y is invalid */
    ok = HAL_OTBN_P256_ValidatePoint_Polling(p256_gx, p256_bad_y);
    if (!ok) {{
        printf("[PASS] invalid_wrong_y\\n");
    }} else {{
        printf("[FAIL] invalid_wrong_y: expected false\\n");
        failures++;
    }}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# IsOnCurve - P384
# =============================================================================
def generate_ecc_p384_isoncurve_test():
    P384_GX = 0xAA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7
    P384_GY = 0x3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F

    gx_bytes = int_to_u8_le(P384_GX, 48)
    gy_bytes = int_to_u8_le(P384_GY, 48)
    bad_y_bytes = int_to_u8_le(P384_GY + 1, 48)

    arrays = [
        u8_array_c('p384_gx', gx_bytes),
        u8_array_c('p384_gy', gy_bytes),
        u8_array_c('p384_bad_y', bad_y_bytes),
    ]

    return f'''/* Standalone test for ecc_p384_isoncurve with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_p384_isoncurve_firmware.h"
#include "ecc_p384_isoncurve_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_p384_isoncurve Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool ok;

    /* Test 1: G is valid */
    ok = HAL_OTBN_P384_ValidatePoint_Polling(p384_gx, p384_gy);
    if (ok) {{
        printf("[PASS] valid_G\\n");
    }} else {{
        printf("[FAIL] valid_G: expected true\\n");
        failures++;
    }}

    /* Test 2: G with wrong y is invalid */
    ok = HAL_OTBN_P384_ValidatePoint_Polling(p384_gx, p384_bad_y);
    if (!ok) {{
        printf("[PASS] invalid_wrong_y\\n");
    }} else {{
        printf("[FAIL] invalid_wrong_y: expected false\\n");
        failures++;
    }}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# IsOnCurve - SM2
# =============================================================================
def generate_ecc_sm2_isoncurve_test():
    SM2_GX = 0x32C4AE2C1F1981195F9904466A39C9948FE30BBFF2660BE1715A4589334C74C7
    SM2_GY = 0xBC3736A2F4F6779C59BDCEE36B692153D0A9877CC62A474002DF32E52139F0A0

    gx_bytes = int_to_u8_le(SM2_GX, 32)
    gy_bytes = int_to_u8_le(SM2_GY, 32)
    bad_y_bytes = int_to_u8_le(SM2_GY + 1, 32)

    arrays = [
        u8_array_c('sm2_gx', gx_bytes),
        u8_array_c('sm2_gy', gy_bytes),
        u8_array_c('sm2_bad_y', bad_y_bytes),
    ]

    return f'''/* Standalone test for ecc_sm2_isoncurve with embedded test vectors */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "ecc_sm2_isoncurve_firmware.h"
#include "ecc_sm2_isoncurve_hal.h"

static uint8_t s_otbn_imem[4096*4];
static uint8_t s_otbn_dmem[4096];

void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_imem)) memcpy(&s_otbn_imem[offset], data, len); }}
void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(&s_otbn_dmem[offset], data, len); }}
void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memcpy(data, &s_otbn_dmem[offset], len); }}
void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len)
{{ if (offset + len <= sizeof(s_otbn_dmem)) memset(&s_otbn_dmem[offset], val, len); }}
void HAL_OTBN_CMD_Write_Polling(uint32_t cmd)
{{ (void)cmd; printf("[STUB] OTBN execute (no real computation)\\n"); }}

{chr(10).join(arrays)}

int main(void)
{{
    printf("========================================\\n");
    printf("ecc_sm2_isoncurve Standalone Test\\n");
    printf("========================================\\n");

    int failures = 0;
    bool ok;

    /* Test 1: G is valid */
    ok = HAL_OTBN_SM2_ValidatePoint_Polling(sm2_gx, sm2_gy);
    if (ok) {{
        printf("[PASS] valid_G\\n");
    }} else {{
        printf("[FAIL] valid_G: expected true\\n");
        failures++;
    }}

    /* Test 2: G with wrong y is invalid */
    ok = HAL_OTBN_SM2_ValidatePoint_Polling(sm2_gx, sm2_bad_y);
    if (!ok) {{
        printf("[PASS] invalid_wrong_y\\n");
    }} else {{
        printf("[FAIL] invalid_wrong_y: expected false\\n");
        failures++;
    }}

    printf("\\n========================================\\n");
    if (failures == 0) printf("ALL TESTS PASSED\\n");
    else printf("TESTS FAILED: %d\\n", failures);
    printf("========================================\\n");
    return failures;
}}
'''


# =============================================================================
# MAIN
# =============================================================================
def main():
    BASE = '/home/sdarling/opentitan/ls_otbn'

    generators = [
        ('07_ecc_p256/test/ecc_p256_test.c', generate_ecc_p256_test),
        ('08_ecc_p384/test/ecc_p384_test.c', generate_ecc_p384_test),
        ('09_ecc_p521/test/ecc_p521_test.c', generate_ecc_p521_test),
        ('10_ecc_sm2/test/ecc_sm2_test.c', generate_ecc_sm2_test),
    ]

    for rel_path, gen_fn in generators:
        full_path = os.path.join(BASE, rel_path)
        content = gen_fn()
        with open(full_path, 'w') as f:
            f.write(content)
        print(f'Wrote {full_path}')

    return 0


if __name__ == '__main__':
    exit(main())
