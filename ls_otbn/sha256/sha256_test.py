#!/usr/bin/env python3
"""
ls_otbn/sha256 黄金参考测试

复用 OpenTitan OTBN 库中的 sha256.s + run_sha256.s，
使用 Python hashlib.sha256 作为黄金参考，通过 ls_otbn/test_framework.py
中的 OtbnSimulator 运行 OTBN 仿真并对比结果。
"""

import hashlib
import os
import random
import struct
import sys

from elftools.elf.elffile import ELFFile

# 引入 ls_otbn 测试框架
_PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(_PROJECT_ROOT, 'ls_otbn'))
from test_framework import OtbnSimulator, TestCase, TestRunner

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'sha256_run.elf')

# SHA-256 初始状态 H[0..7]
# DMEM 中按 [H7, H6, H5, H4, H3, H2, H1, H0] 顺序存放 8 个小端 32-bit 字
SHA256_IV = [
    0x6a09e667,
    0xbb67ae85,
    0x3c6ef372,
    0xa54ff53a,
    0x510e527f,
    0x9b05688c,
    0x1f83d9ab,
    0x5be0cd19,
]


def _get_symbol_addrs(elf_path: str):
    """从 .elf 中解析关键 DMEM 符号地址。"""
    addrs = {}
    with open(elf_path, 'rb') as f:
        elffile = ELFFile(f)
        symtab = elffile.get_section_by_name('.symtab')
        if symtab is None:
            raise RuntimeError("No .symtab found in ELF")
        for sym in symtab.iter_symbols():
            if sym.name in ('state', 'num_msg_chunks', 'msg'):
                addrs[sym.name] = sym['st_value']
    for name in ('state', 'num_msg_chunks', 'msg'):
        if name not in addrs:
            raise RuntimeError(f"Symbol {name} not found in ELF")
    return addrs


def sha256_pad(message: bytes) -> bytes:
    """按 FIPS 180-4 对消息进行 SHA-256 填充。"""
    bit_len = len(message) * 8
    padded = bytearray(message)
    padded.append(0x80)
    # 填充 0x00 直到 (len + 8) % 64 == 0
    while (len(padded) + 8) % 64 != 0:
        padded.append(0x00)
    # 追加 64-bit 大端消息长度（bit）
    padded.extend(struct.pack('>Q', bit_len))
    return bytes(padded)


def _write_state(sim: OtbnSimulator, addr: int, state_words):
    """
    把 8 个 32-bit 初始状态写入 DMEM。

    DMEM 中顺序为 [H7, H6, H5, H4, H3, H2, H1, H0]，每个字小端存放。
    """
    data = b''.join(struct.pack('<I', w) for w in reversed(state_words))
    sim.write_bytes(addr, data)


def _read_digest(sim: OtbnSimulator, addr: int) -> bytes:
    """
    从 DMEM 读回 32-byte digest。

    DMEM 中是 [H7, H6, ..., H0] 小端字，标准 SHA-256 digest 为
    [H0, H1, ..., H7] 大端字，因此需要反转并转换字节序。
    """
    state_bytes = sim.read_bytes(addr, 32)
    words = [int.from_bytes(state_bytes[i:i + 4], 'little') for i in range(0, 32, 4)]
    # DMEM 顺序是 H7..H0，反转后得到 H0..H7
    digest = b''.join(w.to_bytes(4, 'big') for w in reversed(words))
    return digest


def run_otbn_sha256(sim: OtbnSimulator, addrs: dict, message: bytes) -> bytes:
    """运行 OTBN SHA-256 并返回 32-byte digest。"""
    padded = sha256_pad(message)
    n_chunks = len(padded) // 64

    # 写入初始状态
    _write_state(sim, addrs['state'], SHA256_IV)

    # 写入 num_msg_chunks
    sim.write_u32(addrs['num_msg_chunks'], n_chunks)

    # 写入填充后消息（FIPS 大端字节序，write_bytes 会按小端 32-bit word 写入）
    sim.write_bytes(addrs['msg'], padded)

    # 运行
    sim.run()

    # 读回 digest
    return _read_digest(sim, addrs['state'])


def make_test_case(name: str, message: bytes) -> TestCase:
    expected = hashlib.sha256(message).digest()
    return TestCase(
        name=name,
        inputs={'message': message},
        expected={'digest': expected},
    )


def exec_test(sim: OtbnSimulator, addrs: dict, case: TestCase) -> dict:
    digest = run_otbn_sha256(sim, addrs, case.inputs['message'])
    return {'digest': digest}


def main() -> int:
    if not os.path.exists(ELF_PATH):
        print(f"ERROR: ELF not found: {ELF_PATH}")
        print("Please build first with the command in build_cmd")
        return 1

    addrs = _get_symbol_addrs(ELF_PATH)
    print(f"DMEM symbols: {addrs}")

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('ls_otbn/sha256')

    # 标准向量 + 边界用例
    runner.add(make_test_case('empty', b''))
    runner.add(make_test_case('abc', b'abc'))
    runner.add(make_test_case('abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq',
                              b'abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq'))

    # 刚好 1 chunk（消息长度 55 bytes，填充后 64 bytes）
    runner.add(make_test_case('one_chunk_full', b'a' * 55))

    # 跨 2 chunks
    runner.add(make_test_case('two_chunks', b'b' * 100))

    # 较长伪随机消息（固定种子，保证报告可复现）
    rng = random.Random(42)
    runner.add(make_test_case('long_random', rng.randbytes(500)))

    ok = runner.run_all(sim, lambda sim, case: exec_test(sim, addrs, case))

    # 生成报告
    runner.generate_markdown_report(
        output_path=os.path.join(os.path.dirname(__file__), 'report.md'),
        test_method_desc=(
            "使用 Python `hashlib.sha256` 计算黄金参考 digest，"
            "与 OTBN 固件输出逐字节对比。"
        ),
        dmem_layout=(
            f"- `state` @ 0x{addrs['state']:04x} (32 bytes)\n"
            f"- `num_msg_chunks` @ 0x{addrs['num_msg_chunks']:04x} (4 bytes)\n"
            f"- `msg` @ 0x{addrs['msg']:04x} (padded message buffer)"
        ),
    )

    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
