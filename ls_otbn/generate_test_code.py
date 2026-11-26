#!/usr/bin/env python3
"""
Generate test directory contents for each ls_otbn project.
Produces:
  - test/<name>_firmware.h   (IMEM + merged DMEM arrays from ELF)
  - test/<name>_hal.h        (HAL wrapper declarations)
  - test/<name>_hal.c        (HAL wrapper implementation)
  - test/<name>_test.c       (standalone test code)
"""

import subprocess
import os
import sys

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
OBJCOPY = "/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objcopy"
READELF = "/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-readelf"
OBJDUMP = "/home/sdarling/opentitan/tools3/lowrisc-toolchain-rv32imcb-x86_64-20250303-1/bin/riscv32-unknown-elf-objdump"


def to_c_array(name, data):
    lines = [f"const uint8_t {name}[] = {{"]
    row = []
    for b in data:
        row.append(f"0x{b:02x}")
        if len(row) == 16:
            lines.append("    " + ", ".join(row) + ",")
            row = []
    if row:
        lines.append("    " + ", ".join(row) + ",")
    lines.append("};")
    lines.append(f"const uint32_t {name}_size = {len(data)};")
    return "\n".join(lines)


def get_sections(elf_path):
    """Get OTBN-relevant sections from ELF.

    We look for .text (IMEM), .data (initialized DMEM), .bss (uninitialized DMEM),
    and .scratchpad (internal-only DMEM, NOT bus-accessible).
    .scratchpad is excluded from DMEM_TOTAL because it lives at address 0xC00
    which is beyond the 3072-byte bus-accessible DMEM region.
    """
    result = subprocess.run([READELF, "-S", elf_path],
                            capture_output=True, text=True, check=True)
    sections = []
    for line in result.stdout.splitlines():
        if not line.strip().startswith("["):
            continue
        parts = line.split()
        if len(parts) < 10:
            continue
        try:
            sec_name = parts[2]
            sec_type = parts[3]
            addr = int(parts[4], 16)
            size = int(parts[6], 16)
            if sec_name in (".data", ".bss", ".scratchpad", ".text"):
                is_nobits = (sec_type == "NOBITS")
                sections.append((sec_name, addr, size, is_nobits))
        except (ValueError, IndexError):
            continue
    return sections


def get_data_symbols(elf_path):
    result = subprocess.run([READELF, "-s", elf_path],
                            capture_output=True, text=True, check=True)
    syms = {}
    for line in result.stdout.splitlines():
        parts = line.split()
        if len(parts) < 8:
            continue
        try:
            addr = int(parts[1], 16)
            name = parts[7]
            syms[name] = addr
        except (ValueError, IndexError):
            continue
    return syms


def extract_section_raw(elf_path, section):
    tmp = "/tmp/_otbn_section.bin"
    try:
        subprocess.run([OBJCOPY, "-O", "binary", "-j", section, elf_path, tmp],
                       check=True, capture_output=True)
        with open(tmp, "rb") as f:
            return f.read()
    except subprocess.CalledProcessError:
        return b""


def build_merged_dmem(elf_path, sections):
    """Build merged DMEM buffer from .data and .bss sections only.

    .scratchpad is excluded because it lives at address 0xC00 (3072),
    beyond the bus-accessible DMEM region (0-3071 bytes).
    """
    max_end = 0
    for name, addr, size, is_nobits in sections:
        if name in (".data", ".bss"):
            max_end = max(max_end, addr + size)
    if max_end == 0:
        return b""
    buf = bytearray(max_end)
    for name, addr, size, is_nobits in sections:
        if name in (".data", ".bss") and not is_nobits:
            data = extract_section_raw(elf_path, name)
            buf[addr:addr + len(data)] = data
    return bytes(buf)


def get_dmem_total(sections):
    """Compute DMEM total from .data and .bss sections only.

    .scratchpad is excluded because it lives at address 0xC00 (3072),
    beyond the bus-accessible DMEM region.
    """
    total = 0
    for name, addr, size, is_nobits in sections:
        if name in (".data", ".bss"):
            total = max(total, addr + size)
    return total


PROJECTS = [
    ("07_ecc_p256", "ecc_p256"),
    ("08_ecc_p384", "ecc_p384"),
    ("09_ecc_p521", "ecc_p521"),
    ("10_ecc_sm2", "ecc_sm2"),
]


def generate_firmware_h(proj_dir, name, elf_path, sections):
    imem = extract_section_raw(elf_path, ".text")
    dmem = build_merged_dmem(elf_path, sections)
    dmem_total = get_dmem_total(sections)

    out = []
    out.append(f"/* Auto-generated from {elf_path} */")
    out.append(f"/* Do not edit manually */")
    out.append("")
    out.append("#include <stdint.h>")
    out.append("")
    out.append(to_c_array(f"g_{name}_imem", imem))
    out.append("")
    out.append(to_c_array(f"g_{name}_dmem", dmem))
    out.append("")
    out.append("")

    path = os.path.join(proj_dir, "test", f"{name}_firmware.h")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write("\n".join(out))
    print(f"  -> {path}")
    return dmem_total


def fmt_define(name, offset):
    if offset is None:
        return None
    return f"#define {name:24s} ({offset})"


def generate_bn_hal(proj_dir, name, syms, dmem_total):
    mode_off = syms.get("mode", 0)
    nlimbs_off = syms.get("nlimbs", 4)
    op_a_off = syms.get("op_a")
    op_b_off = syms.get("op_b")
    result_off = syms.get("result")
    modulus_off = syms.get("modulus")
    exponent_off = syms.get("exponent")

    prefix = name.upper()
    short = name.replace("bn_", "")
    SHORT = short.upper()

    defs = [
        fmt_define(f"{prefix}_MODE_OFFSET", mode_off),
        fmt_define(f"{prefix}_NLIMBS_OFFSET", nlimbs_off),
        fmt_define(f"{prefix}_OP_A_OFFSET", op_a_off),
        fmt_define(f"{prefix}_OP_B_OFFSET", op_b_off),
    ]
    if result_off is not None:
        defs.append(fmt_define(f"{prefix}_RESULT_OFFSET", result_off))
    if modulus_off is not None:
        defs.append(fmt_define(f"{prefix}_MODULUS_OFFSET", modulus_off))
    if exponent_off is not None:
        defs.append(fmt_define(f"{prefix}_EXPONENT_OFFSET", exponent_off))

    # Per-project custom API and implementation
    if name == "bn_mul":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,\n                              uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,
                              uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   op_a,  nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   op_b,  nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, result, nlimbs * 64);
    return true;
}}"""
    elif name == "bn_div":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *dividend, const uint32_t *divisor,\n                              uint32_t nlimbs, uint32_t *quotient, uint32_t *remainder);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *dividend, const uint32_t *divisor,
                              uint32_t nlimbs, uint32_t *quotient, uint32_t *remainder)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   dividend, nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   divisor,  nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, quotient,  nlimbs * 32);
    HAL_OTBN_DMEM_Read({prefix}_OP_A_OFFSET,   remainder, nlimbs * 32);
    return true;
}}"""
    elif name == "bn_modmult":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,\n                              const uint32_t *modulus, uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,
                              const uint32_t *modulus, uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   op_a,    nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   op_b,    nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_MODULUS_OFFSET, modulus, nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, result, nlimbs * 32);
    return true;
}}"""
    elif name == "bn_gcd":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,\n                              uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,
                              uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   op_a,  nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   op_b,  nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    /* Result is written back to op_b by firmware */
    HAL_OTBN_DMEM_Read({prefix}_OP_B_OFFSET, result, nlimbs * 32);
    return true;
}}"""
    elif name == "bn_modexp":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *base, const uint32_t *exp,\n                              const uint32_t *modulus, uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *base, const uint32_t *exp,
                              const uint32_t *modulus, uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   base,    nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   exp,     nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_MODULUS_OFFSET, modulus, nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, result, nlimbs * 32);
    return true;
}}"""
    elif name == "bn_modinv":
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *n, const uint32_t *modulus,\n                              uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *n, const uint32_t *modulus,
                              uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t nl   = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &nl,   sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   n,       nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_MODULUS_OFFSET, modulus, nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, result, nlimbs * 32);
    return true;
}}"""
    else:
        api_decl = f"bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,\n                              uint32_t nlimbs, uint32_t *result);"
        api_impl = f"""bool HAL_OTBN_{SHORT}_Polling(const uint32_t *op_a, const uint32_t *op_b,
                              uint32_t nlimbs, uint32_t *result)
{{
    uint32_t mode = {prefix}_MODE_VALUE;
    uint32_t n    = nlimbs;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET,   &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_NLIMBS_OFFSET, &n,    sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_OP_A_OFFSET,   op_a,  nlimbs * 32);
    HAL_OTBN_DMEM_Write({prefix}_OP_B_OFFSET,   op_b,  nlimbs * 32);

    HAL_OTBN_CMD_Write_Polling(1);

    HAL_OTBN_DMEM_Read({prefix}_RESULT_OFFSET, result, nlimbs * 32);
    return true;
}}"""

    h_content = f"""/* Auto-generated HAL for {name} */
#ifndef {prefix}_HAL_H
#define {prefix}_HAL_H

#include <stdint.h>
#include <stdbool.h>

/* DMEM layout offsets (from ELF symbol table) */
{chr(10).join(d for d in defs if d)}

#define {prefix}_IMEM_SIZE  (g_{name}_imem_size)
#define {prefix}_DMEM_SIZE  (g_{name}_dmem_size)
#define {prefix}_DMEM_TOTAL ({dmem_total})

/* External firmware data */
extern const uint8_t g_{name}_imem[];
extern const uint32_t g_{name}_imem_size;
extern const uint8_t g_{name}_dmem[];
extern const uint32_t g_{name}_dmem_size;

/* Chip HAL functions (provided by target platform) */
extern void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len);
extern void HAL_OTBN_CMD_Write_Polling(uint32_t cmd);

/* API */
{api_decl}

#endif /* {prefix}_HAL_H */
"""

    c_content = f"""/* Auto-generated HAL implementation for {name} */
#include "{name}_hal.h"
#include "{name}_firmware.h"

#define {prefix}_MODE_VALUE  (0x1001)

{api_impl}
"""

    h_path = os.path.join(proj_dir, "test", f"{name}_hal.h")
    c_path = os.path.join(proj_dir, "test", f"{name}_hal.c")
    with open(h_path, "w") as f:
        f.write(h_content)
    with open(c_path, "w") as f:
        f.write(c_content)
    print(f"  -> {h_path}, {c_path}")


def generate_ecc_hal(proj_dir, name, syms, dmem_total, field_bytes):
    mode_off = syms.get("mode")
    curve_id_off = syms.get("curve_id")
    ok_off = syms.get("ok")
    scalar_d_off = syms.get("scalar_d")
    scalar_u_off = syms.get("scalar_u")
    x_off = syms.get("x") or syms.get("px")
    y_off = syms.get("y") or syms.get("py")
    qx_off = syms.get("point_q_x") or syms.get("qx")
    qy_off = syms.get("point_q_y") or syms.get("qy")
    rx_off = syms.get("rx")
    ry_off = syms.get("ry")
    k_off = syms.get("k")
    p_off = syms.get("P")
    q_off = syms.get("Q")
    r_off = syms.get("R")

    prefix = name.upper()
    short = name.replace("ecc_", "").replace("_isoncurve", "")
    SHORT = short.upper()

    defs = []
    if mode_off is not None:
        defs.append(fmt_define(f"{prefix}_MODE_OFFSET", mode_off))
    if curve_id_off is not None:
        defs.append(fmt_define(f"{prefix}_CURVE_ID_OFFSET", curve_id_off))
    if ok_off is not None:
        defs.append(fmt_define(f"{prefix}_OK_OFFSET", ok_off))
    if scalar_d_off is not None:
        defs.append(fmt_define(f"{prefix}_SCALAR_D_OFFSET", scalar_d_off))
    if scalar_u_off is not None:
        defs.append(fmt_define(f"{prefix}_SCALAR_U_OFFSET", scalar_u_off))
    if x_off is not None:
        defs.append(fmt_define(f"{prefix}_X_OFFSET", x_off))
    if y_off is not None:
        defs.append(fmt_define(f"{prefix}_Y_OFFSET", y_off))
    if qx_off is not None:
        defs.append(fmt_define(f"{prefix}_QX_OFFSET", qx_off))
    if qy_off is not None:
        defs.append(fmt_define(f"{prefix}_QY_OFFSET", qy_off))
    if rx_off is not None:
        defs.append(fmt_define(f"{prefix}_RX_OFFSET", rx_off))
    if ry_off is not None:
        defs.append(fmt_define(f"{prefix}_RY_OFFSET", ry_off))
    if k_off is not None:
        defs.append(fmt_define(f"{prefix}_K_OFFSET", k_off))
    if p_off is not None:
        defs.append(fmt_define(f"{prefix}_P_OFFSET", p_off))
    if q_off is not None:
        defs.append(fmt_define(f"{prefix}_Q_OFFSET", q_off))
    if r_off is not None:
        defs.append(fmt_define(f"{prefix}_R_OFFSET", r_off))

    if "p521" in name:
        modes = {"SCALAR_MULT": 0x521, "BASE_MULT": 0x522, "POINT_ADD": 0x523}
    elif "isoncurve" in name:
        modes = {"VALIDATE": 4}
    else:
        modes = {"SCALAR_MULT": 1, "POINT_ADD": 2, "DOUBLE_SCALAR": 3,
                 "CURVE_INIT": 4, "BASE_MULT": 5}

    mode_defs = []
    for mode_name, val in modes.items():
        mode_defs.append(f"#define {prefix}_MODE_{mode_name:14s} ({val})")

    if "p521" in name:
        coord_size = 96
        extra_def = f"#define {prefix}_COORD_BYTES  ({coord_size})  /* 3 WDRs = 96 bytes, 4-byte aligned for HAL */"
    else:
        extra_def = ""

    h_content = f"""/* Auto-generated HAL for {name} */
#ifndef {prefix}_HAL_H
#define {prefix}_HAL_H

#include <stdint.h>
#include <stdbool.h>

/* Operation modes */
{chr(10).join(mode_defs)}

/* DMEM layout offsets (from ELF symbol table) */
{chr(10).join(d for d in defs if d)}

#define {prefix}_FIELD_BYTES  ({field_bytes})
{extra_def}
#define {prefix}_IMEM_SIZE    (g_{name}_imem_size)
#define {prefix}_DMEM_SIZE    (g_{name}_dmem_size)
#define {prefix}_DMEM_TOTAL   ({dmem_total})

/* External firmware data */
extern const uint8_t g_{name}_imem[];
extern const uint32_t g_{name}_imem_size;
extern const uint8_t g_{name}_dmem[];
extern const uint32_t g_{name}_dmem_size;

/* Chip HAL functions (provided by target platform) */
extern void HAL_OTBN_IMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Write(uint32_t offset, const uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Read(uint32_t offset, uint32_t *data, uint32_t len);
extern void HAL_OTBN_DMEM_Set(uint32_t offset, uint8_t val, uint32_t len);
extern void HAL_OTBN_CMD_Write_Polling(uint32_t cmd);

/* APIs */
"""

    c_content = f"""/* Auto-generated HAL implementation for {name} */
#include "{name}_hal.h"
#include "{name}_firmware.h"
#include <string.h>

"""

    if "isoncurve" in name:
        h_content += f"""bool HAL_OTBN_{SHORT}_ValidatePoint_Polling(const uint8_t *x,
                                                          const uint8_t *y);
"""
        c_content += f"""bool HAL_OTBN_{SHORT}_ValidatePoint_Polling(const uint8_t *x,
                                                          const uint8_t *y)
{{
    uint32_t mode = {prefix}_MODE_VALIDATE;

    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);

    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_X_OFFSET, (const uint32_t *)x, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_Y_OFFSET, (const uint32_t *)y, {prefix}_FIELD_BYTES);

    HAL_OTBN_CMD_Write_Polling(1); /* HAL_OTBN_CMD_EXECUTE */

    uint32_t ok = 0;
    HAL_OTBN_DMEM_Read({prefix}_OK_OFFSET, &ok, sizeof(uint32_t));
    return (ok != 0);
}}
"""
    elif "p521" in name:
        # P-521 stores each coordinate in 3 WDRs = 96 bytes (66 data + 30 padding)
        # FIELD_BYTES = 66, but coordinate spacing in DMEM is 96
        # HAL DMEM_Write requires 4-byte aligned length, so we write 96 bytes
        coord_size = 96
        field_bytes = f"{prefix}_COORD_BYTES"
        h_content += f"""void HAL_OTBN_{SHORT}_ScalarMult_Polling(const uint8_t *k,
                                                     const uint8_t *px, const uint8_t *py,
                                                     uint8_t *rx, uint8_t *ry);
void HAL_OTBN_{SHORT}_BaseMult_Polling(const uint8_t *k,
                                                   uint8_t *rx, uint8_t *ry);
void HAL_OTBN_{SHORT}_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                                   const uint8_t *qx, const uint8_t *qy,
                                                   uint8_t *rx, uint8_t *ry);
"""
        c_content += f"""static void {name}_setup_dmem(void)
{{
    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);
}}

void HAL_OTBN_{SHORT}_ScalarMult_Polling(const uint8_t *k,
                                         const uint8_t *px, const uint8_t *py,
                                         uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_SCALAR_MULT;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_K_OFFSET, (const uint32_t *)k, {field_bytes});
    HAL_OTBN_DMEM_Write({prefix}_P_OFFSET, (const uint32_t *)px, {field_bytes});
    HAL_OTBN_DMEM_Write({prefix}_P_OFFSET + {coord_size},
                        (const uint32_t *)py, {field_bytes});
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET, (uint32_t *)rx, {field_bytes});
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET + {coord_size},
                       (uint32_t *)ry, {field_bytes});
}}

void HAL_OTBN_{SHORT}_BaseMult_Polling(const uint8_t *k,
                                       uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_BASE_MULT;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_K_OFFSET, (const uint32_t *)k, {field_bytes});
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET, (uint32_t *)rx, {field_bytes});
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET + {coord_size},
                       (uint32_t *)ry, {field_bytes});
}}

void HAL_OTBN_{SHORT}_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                       const uint8_t *qx, const uint8_t *qy,
                                       uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_POINT_ADD;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_P_OFFSET, (const uint32_t *)px, {field_bytes});
    HAL_OTBN_DMEM_Write({prefix}_P_OFFSET + {coord_size},
                        (const uint32_t *)py, {field_bytes});
    HAL_OTBN_DMEM_Write({prefix}_Q_OFFSET, (const uint32_t *)qx, {field_bytes});
    HAL_OTBN_DMEM_Write({prefix}_Q_OFFSET + {coord_size},
                        (const uint32_t *)qy, {field_bytes});
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET, (uint32_t *)rx, {field_bytes});
    HAL_OTBN_DMEM_Read({prefix}_R_OFFSET + {coord_size},
                       (uint32_t *)ry, {field_bytes});
}}
"""
    else:
        h_content += f"""void HAL_OTBN_{SHORT}_ScalarMult_Polling(const uint8_t *scalar_d,
                                                     const uint8_t *px, const uint8_t *py,
                                                     uint8_t *rx, uint8_t *ry);
void HAL_OTBN_{SHORT}_BaseMult_Polling(const uint8_t *scalar_d,
                                                   uint8_t *rx, uint8_t *ry);
void HAL_OTBN_{SHORT}_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                                   const uint8_t *qx, const uint8_t *qy,
                                                   uint8_t *rx, uint8_t *ry);
"""
        c_content += f"""static void {name}_setup_dmem(void)
{{
    HAL_OTBN_IMEM_Write(0, (const uint32_t *)g_{name}_imem, {prefix}_IMEM_SIZE);
    HAL_OTBN_DMEM_Set(0, 0, {prefix}_DMEM_TOTAL);
    HAL_OTBN_DMEM_Write(0, (const uint32_t *)g_{name}_dmem, {prefix}_DMEM_SIZE);
}}

void HAL_OTBN_{SHORT}_ScalarMult_Polling(const uint8_t *scalar_d,
                                         const uint8_t *px, const uint8_t *py,
                                         uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_SCALAR_MULT;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_SCALAR_D_OFFSET,
                        (const uint32_t *)scalar_d, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_X_OFFSET, (const uint32_t *)px, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_Y_OFFSET, (const uint32_t *)py, {prefix}_FIELD_BYTES);
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_{'RX' if rx_off is not None else 'X'}_OFFSET, (uint32_t *)rx, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Read({prefix}_{'RY' if ry_off is not None else 'Y'}_OFFSET, (uint32_t *)ry, {prefix}_FIELD_BYTES);
}}

void HAL_OTBN_{SHORT}_BaseMult_Polling(const uint8_t *scalar_d,
                                       uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_BASE_MULT;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_SCALAR_D_OFFSET,
                        (const uint32_t *)scalar_d, {prefix}_FIELD_BYTES);
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_{'RX' if rx_off is not None else 'X'}_OFFSET, (uint32_t *)rx, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Read({prefix}_{'RY' if ry_off is not None else 'Y'}_OFFSET, (uint32_t *)ry, {prefix}_FIELD_BYTES);
}}

void HAL_OTBN_{SHORT}_PointAdd_Polling(const uint8_t *px, const uint8_t *py,
                                       const uint8_t *qx, const uint8_t *qy,
                                       uint8_t *rx, uint8_t *ry)
{{
    uint32_t mode = {prefix}_MODE_POINT_ADD;
    {name}_setup_dmem();
    HAL_OTBN_DMEM_Write({prefix}_MODE_OFFSET, &mode, sizeof(uint32_t));
    HAL_OTBN_DMEM_Write({prefix}_X_OFFSET, (const uint32_t *)px, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_Y_OFFSET, (const uint32_t *)py, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_QX_OFFSET, (const uint32_t *)qx, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Write({prefix}_QY_OFFSET, (const uint32_t *)qy, {prefix}_FIELD_BYTES);
    HAL_OTBN_CMD_Write_Polling(1);
    HAL_OTBN_DMEM_Read({prefix}_{'RX' if rx_off is not None else 'X'}_OFFSET, (uint32_t *)rx, {prefix}_FIELD_BYTES);
    HAL_OTBN_DMEM_Read({prefix}_{'RY' if ry_off is not None else 'Y'}_OFFSET, (uint32_t *)ry, {prefix}_FIELD_BYTES);
}}
"""

    h_content += "\n#endif /* " + prefix + "_HAL_H */\n"

    h_path = os.path.join(proj_dir, "test", f"{name}_hal.h")
    c_path = os.path.join(proj_dir, "test", f"{name}_hal.c")
    with open(h_path, "w") as f:
        f.write(h_content)
    with open(c_path, "w") as f:
        f.write(c_content)
    print(f"  -> {h_path}, {c_path}")


def generate_test_c(proj_dir, name):
    c_content = f"""/* Standalone test for {name} */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#include "{name}_firmware.h"
#include "{name}_hal.h"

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
/* Simple test entry                                                        */
/* ======================================================================== */
int main(void)
{{
    printf("========================================\\n");
    printf("{name} Standalone Test\\n");
    printf("========================================\\n");
    printf("IMEM size: %u bytes\\n", (unsigned){name.upper()}_IMEM_SIZE);
    printf("DMEM size: %u bytes\\n", (unsigned){name.upper()}_DMEM_SIZE);
    printf("DMEM total: %u bytes\\n", (unsigned){name.upper()}_DMEM_TOTAL);
    printf("\\nNOTE: This is a compilation/structural test only.\\n");
    printf("      Real OTBN execution requires chip-specific HAL.\\n");
    return 0;
}}
"""
    path = os.path.join(proj_dir, "test", f"{name}_test.c")
    with open(path, "w") as f:
        f.write(c_content)
    print(f"  -> {path}")


def main():
    for proj, name in PROJECTS:
        proj_dir = os.path.join(BASE_DIR, proj)
        elf = os.path.join(proj_dir, f"{name}.elf")
        if not os.path.exists(elf):
            print(f"SKIP {proj}: {elf} not found")
            continue

        print(f"Processing {proj}...")
        sections = get_sections(elf)
        dmem_total = generate_firmware_h(proj_dir, name, elf, sections)
        syms = get_data_symbols(elf)

        if name.startswith("bn_"):
            generate_bn_hal(proj_dir, name, syms, dmem_total)
        elif name.startswith("ecc_"):
            field_bytes = 32
            if "p384" in name:
                field_bytes = 48
            elif "p521" in name:
                field_bytes = 66
            generate_ecc_hal(proj_dir, name, syms, dmem_total, field_bytes)
        else:
            h_stub = os.path.join(proj_dir, "test", f"{name}_hal.h")
            c_stub = os.path.join(proj_dir, "test", f"{name}_hal.c")
            open(h_stub, "w").write(f"/* TODO: HAL for {name} */\n")
            open(c_stub, "w").write(f"/* TODO: HAL for {name} */\n")
            print(f"  -> {h_stub}, {c_stub} (stub)")

        generate_test_c(proj_dir, name)

    print("\nDone.")


if __name__ == "__main__":
    main()
