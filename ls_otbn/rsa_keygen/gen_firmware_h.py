#!/usr/bin/env python3
"""
从 OTBN 反汇编文件 (.asm) 中提取 IMEM/DMEM 初始数据，
生成 rsa_keygen_firmware.h。

用法:
    python3 gen_firmware_h.py rsa_keygen.asm rsa_keygen_firmware.h
"""

import sys
import re


def parse_section(asm_lines, section_name):
    """从 asm 文件中解析指定 section 的原始字节。"""
    marker = f"Contents of section {section_name}:"
    data = bytearray()
    in_section = False

    for line in asm_lines:
        line = line.rstrip('\n')
        if in_section:
            # Section 结束：空行、新的 Contents、或 Disassembly
            if not line.strip() or line.startswith('Disassembly of section'):
                break
            if line.startswith('Contents of section'):
                break

            # 行格式： " 0000 fbefff01 37010000 ..."
            # 去掉前导空格，按空白分割
            parts = line.strip().split()
            if not parts:
                continue

            # 第一个 token 是 offset（十六进制），后面是 4 字节 hex group
            # 例如：fbefff01 -> 4 字节，按 objdump 显示顺序直接解析
            for token in parts[1:]:
                token = token.strip()
                if len(token) != 8:
                    # 可能是 ASCII 注释部分，跳过
                    continue
                try:
                    data.extend(bytes.fromhex(token))
                except ValueError:
                    continue
        else:
            if line.strip() == marker:
                in_section = True

    return bytes(data)


def bytes_to_c_array(name, data):
    lines = [f'const uint8_t {name}[] = {{']
    row = []
    for i, b in enumerate(data):
        row.append(f'0x{b:02x}')
        if (i + 1) % 16 == 0 or i == len(data) - 1:
            lines.append('    ' + ', '.join(row) + ',')
            row = []
    lines.append('};')
    return '\n'.join(lines)


def main():
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <input.asm> <output.h>")
        sys.exit(1)

    asm_path = sys.argv[1]
    out_path = sys.argv[2]

    with open(asm_path, 'r') as f:
        asm_lines = f.readlines()

    # OTBN embed object 的 section 名
    imem = parse_section(asm_lines, '.rodata.otbn.text')
    dmem = parse_section(asm_lines, '.rodata.otbn.data')

    content = f'''/* Auto-generated from {asm_path} */
/* Do not edit manually */

#include <stdint.h>

const uint32_t g_rsa_keygen_imem_size = {len(imem)}U;
const uint32_t g_rsa_keygen_dmem_size = {len(dmem)}U;

{bytes_to_c_array('g_rsa_keygen_imem', imem)}

{bytes_to_c_array('g_rsa_keygen_dmem', dmem)}
'''

    with open(out_path, 'w') as f:
        f.write(content)

    print(f'Generated {out_path}: IMEM={len(imem)} bytes, DMEM={len(dmem)} bytes')


if __name__ == '__main__':
    main()
