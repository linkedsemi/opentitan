#!/usr/bin/env python3
"""
ls_otbn/sha512 黄金参考测试

复用 OpenTitan OTBN 库中的 sha512.s + run_sha512.s，
使用 Python hashlib.sha512 作为黄金参考，通过 ls_otbn/test_framework.py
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

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'sha512_run.elf')

# SHA-512 初始状态 H[0..7]
SHA512_IV = [
    0x6a09e667f3bcc908,
    0xbb67ae8584caa73b,
    0x3c6ef372fe94f82b,
    0xa54ff53a5f1d36f1,
    0x510e527fade682d1,
    0x9b05688c2b3e6c1f,
    0x1f83d9abfb41bd6b,
    0x5be0cd19137e2179,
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
            if sym.name in ('state', 'n_chunks', 'msg'):
                addrs[sym.name] = sym['st_value']
    for name in ('state', 'n_chunks', 'msg'):
        if name not in addrs:
            raise RuntimeError(f"Symbol {name} not found in ELF")
    return addrs


def sha512_pad(message: bytes) -> bytes:
    """按 FIPS 180-4 对消息进行 SHA-512 填充。"""
    bit_len = len(message) * 8
    padded = bytearray(message)
    padded.append(0x80)
    # 填充 0x00 直到 (len + 16) % 128 == 0
    while (len(padded) + 16) % 128 != 0:
        padded.append(0x00)
    # 追加 128-bit 大端消息长度（bit）
    padded.extend(struct.pack('>QQ', 0, bit_len))
    return bytes(padded)


def _word_swap_bytes(padded: bytes) -> bytes:
    """
    将已填充消息转换为 sha512.s 期望的 DMEM 字节序。

    sha512.s 要求每个 64-bit 消息字以小端形式存放，
    即对每个 8-byte 字做字节反转。
    """
    if len(padded) % 8 != 0:
        raise ValueError("padded message length must be multiple of 8")
    out = bytearray()
    for i in range(0, len(padded), 8):
        out.extend(padded[i:i + 8][::-1])
    return bytes(out)


def _write_state(sim: OtbnSimulator, addr: int, state_words):
    """把 8 个 64-bit 初始状态写入 DMEM，每个字占 32-byte cell 的低 8 字节。"""
    for i, word in enumerate(state_words):
        sim.write_bytes(addr + i * 32, struct.pack('<Q', word))


def _read_digest(sim: OtbnSimulator, addr: int) -> bytes:
    """从 DMEM 读回 64-byte digest。

    DMEM 中每个 64-bit 状态字以小端字节序存放，
    而标准 SHA-512 digest 要求大端输出，因此需要逐字转换。
    """
    digest = bytearray()
    for i in range(8):
        word_bytes = sim.read_bytes(addr + i * 32, 8)
        word = int.from_bytes(word_bytes, 'little')
        digest.extend(word.to_bytes(8, 'big'))
    return bytes(digest)


def run_otbn_sha512(sim: OtbnSimulator, addrs: dict, message: bytes) -> bytes:
    """运行 OTBN SHA-512 并返回 64-byte digest。"""
    padded = sha512_pad(message)
    n_chunks = len(padded) // 128

    # 写入初始状态
    _write_state(sim, addrs['state'], SHA512_IV)

    # 写入 n_chunks
    sim.write_u32(addrs['n_chunks'], n_chunks)

    # 写入填充后消息（按 OTBN 字节序转换）
    sim.write_bytes(addrs['msg'], _word_swap_bytes(padded))

    # 运行
    sim.run()

    # 读回 digest
    return _read_digest(sim, addrs['state'])


def make_test_case(name: str, message: bytes) -> TestCase:
    expected = hashlib.sha512(message).digest()
    return TestCase(
        name=name,
        inputs={'message': message},
        expected={'digest': expected},
    )


def exec_test(sim: OtbnSimulator, addrs: dict, case: TestCase) -> dict:
    digest = run_otbn_sha512(sim, addrs, case.inputs['message'])
    return {'digest': digest}


def main() -> int:
    if not os.path.exists(ELF_PATH):
        print(f"ERROR: ELF not found: {ELF_PATH}")
        print("Please build first with the command in build_cmd")
        return 1

    addrs = _get_symbol_addrs(ELF_PATH)
    print(f"DMEM symbols: {addrs}")

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('ls_otbn/sha512')

    # 标准向量 + 边界用例
    runner.add(make_test_case('empty', b''))
    runner.add(make_test_case('abc', b'abc'))
    runner.add(make_test_case('abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq',
                              b'abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq'))

    # 刚好 1 chunk（消息长度 111 bytes，填充后 128 bytes）
    runner.add(make_test_case('one_chunk_full', b'a' * 111))

    # 跨 2 chunks
    runner.add(make_test_case('two_chunks', b'b' * 200))

    # 较长伪随机消息（固定种子，保证报告可复现）
    rng = random.Random(42)
    runner.add(make_test_case('long_random', rng.randbytes(1000)))

    ok = runner.run_all(sim, lambda sim, case: exec_test(sim, addrs, case))

    # 生成报告
    runner.generate_markdown_report(
        output_path=os.path.join(os.path.dirname(__file__), 'report.md'),
        test_method_desc=(
            "使用 Python `hashlib.sha512` 计算黄金参考 digest，"
            "与 OTBN 固件输出逐字节对比。"
        ),
        dmem_layout=(
            f"- `state` @ 0x{addrs['state']:04x} (256 bytes)\n"
            f"- `n_chunks` @ 0x{addrs['n_chunks']:04x} (4 bytes)\n"
            f"- `msg` @ 0x{addrs['msg']:04x} (padded message buffer)"
        ),
    )

    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
