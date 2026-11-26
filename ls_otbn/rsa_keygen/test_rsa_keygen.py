#!/usr/bin/env python3
"""
RSA 密钥生成测试脚本。

使用 Python `sympy` 生成 RSA 素数并计算黄金参考值 (n, d)，
与 OTBN `rsa_keygen` 固件的 `COFACTOR` 模式输出对比。

由于 GEN 模式依赖 OTBN 内部 RND/URND，难以在 Python 中精确复现，
本脚本主要测试 COFACTOR 模式：给定 n 和一个因子（p 或 q），
固件应能恢复出另一个因子并推导出私钥指数 d。
"""

import sys
import os
import math

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from test_framework import OtbnSimulator, TestCase, TestRunner

# sympy 用于生成大素数
try:
    import sympy
except ImportError as e:
    raise ImportError("RSA keygen test requires sympy: pip install sympy") from e


ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'rsa_keygen.elf')

# DMEM 布局（由反汇编/链接脚本确认）
ADDR_MODE = 0x720
ADDR_STATUS = 0x740
ADDR_RSA_N = 0x000    # plen*2 limbs, up to 4096 bits
ADDR_RSA_D = 0x200    # plen*2 limbs
ADDR_RSA_COFACTOR = 0x400  # plen limbs
ADDR_RSA_P = 0x000    # candidate/p, plen limbs
ADDR_RSA_Q = 0x200    # q, plen limbs (alias of rsa_d area)

# 模式 magic 值（与 main.s 中定义一致）
MODE_COFACTOR_RSA_2048 = 0x34e
MODE_COFACTOR_RSA_3072 = 0x0db
MODE_COFACTOR_RSA_4096 = 0x794
MODE_CHECK_PRIME_RSA_2048 = 0x48e
MODE_CHECK_PRIME_RSA_3072 = 0x018
MODE_CHECK_PRIME_RSA_4096 = 0x442
MODE_KEY_FROM_PQ_RSA_2048 = 0x3aa
MODE_KEY_FROM_PQ_RSA_3072 = 0x005
MODE_KEY_FROM_PQ_RSA_4096 = 0x3fd

PRIME_PASS = 0xFFFFFFFF
PRIME_FAIL = 0x00000000

E = 65537


def plen_for_bits(bits: int) -> int:
    """根据 RSA 模数位数返回素数 limb 数。"""
    return bits // 512


def generate_prime_pair(bits: int):
    """生成一对 RSA 素数 p, q（各 bits/2 位）。"""
    half = bits // 2
    lower = 1 << (half - 1)
    upper = 1 << half
    while True:
        p = sympy.randprime(lower, upper)
        q = sympy.randprime(lower, upper)
        if p != q and abs(p - q) >= (1 << (half - 100)):
            return p, q


def generate_prime_candidate(bits: int, pass_check: bool) -> int:
    """生成一个 candidate：真实素数或随机奇合数。

    OTBN 的 Miller-Rabin 实现要求 candidate ≡ 3 (mod 4)，并会在内部把
    最低两位强置为 1。为了保证测试的是候选值本身，这里强制生成的
    candidate 最低 3 位为 1（≡ 7 mod 8）。
    """
    half = bits // 2
    lower = 1 << (half - 1)
    upper = 1 << half
    if pass_check:
        while True:
            cand = sympy.randprime(lower, upper)
            if cand & 0x7 == 0x7:
                return cand
    # 返回一个明显合数的随机奇数（p*q，其中 p,q 为 half/2 位素数）
    quarter = half // 2
    while True:
        a = sympy.randprime(1 << (quarter - 1), 1 << quarter)
        b = sympy.randprime(1 << (quarter - 1), 1 << quarter)
        cand = a * b
        if cand & 0x7 == 0x7:
            return cand


def derive_d(p: int, q: int) -> int:
    """计算 RSA 私钥指数 d = e^-1 mod LCM(p-1, q-1)。"""
    lam = (p - 1) * (q - 1) // math.gcd(p - 1, q - 1)
    return pow(E, -1, lam)


def write_int_limbs(sim: OtbnSimulator, addr: int, value: int, nlimbs: int):
    """将大整数按 256-bit limb 小端写入 DMEM。"""
    mask = (1 << 256) - 1
    for i in range(nlimbs):
        sim.write_u256(addr + i * 32, (value >> (256 * i)) & mask)


def read_int_limbs(sim: OtbnSimulator, addr: int, nlimbs: int) -> int:
    """从 DMEM 按 256-bit limb 小端读取大整数。"""
    result = 0
    for i in range(nlimbs):
        result |= sim.read_u256(addr + i * 32) << (256 * i)
    return result


def run_otbn_keygen_cofactor(sim: OtbnSimulator, n: int, cofactor: int,
                             mode: int, plen: int) -> tuple:
    """运行 OTBN RSA COFACTOR 模式，返回 (out_n, out_d)。"""
    sim.write_u32(ADDR_MODE, mode)
    write_int_limbs(sim, ADDR_RSA_N, n, plen * 2)
    write_int_limbs(sim, ADDR_RSA_COFACTOR, cofactor, plen)

    sim.run()

    out_n = read_int_limbs(sim, ADDR_RSA_N, plen * 2)
    out_d = read_int_limbs(sim, ADDR_RSA_D, plen * 2)
    return out_n, out_d


def run_otbn_check_prime(sim: OtbnSimulator, candidate: int,
                         mode: int, plen: int) -> bool:
    """运行 OTBN RSA CHECK_PRIME 模式，返回是否通过。"""
    sim.write_u32(ADDR_MODE, mode)
    write_int_limbs(sim, ADDR_RSA_P, candidate, plen)

    sim.run()

    status = sim.read_u32(ADDR_STATUS)
    return status == PRIME_PASS


def run_otbn_key_from_pq(sim: OtbnSimulator, p: int, q: int,
                         mode: int, plen: int) -> tuple:
    """运行 OTBN RSA KEY_FROM_PQ 模式，返回 (out_n, out_d)。"""
    sim.write_u32(ADDR_MODE, mode)
    write_int_limbs(sim, ADDR_RSA_P, p, plen)
    write_int_limbs(sim, ADDR_RSA_Q, q, plen)

    sim.run()

    out_n = read_int_limbs(sim, ADDR_RSA_N, plen * 2)
    out_d = read_int_limbs(sim, ADDR_RSA_D, plen * 2)
    return out_n, out_d


def make_cofactor_case(name: str, bits: int, use_p: bool = True) -> TestCase:
    """构造一个 COFACTOR 模式测试用例。"""
    p, q = generate_prime_pair(bits)
    n = p * q
    d = derive_d(p, q)
    cofactor = p if use_p else q

    return TestCase(
        name=name,
        inputs={'bits': bits, 'p': p, 'q': q, 'cofactor': cofactor},
        expected={'n': n, 'd': d}
    )


def exec_test(sim: OtbnSimulator, case: TestCase) -> dict:
    """根据用例名称分发到对应的执行函数。"""
    if case.name.startswith('cofactor_'):
        return exec_cofactor_test(sim, case)
    elif case.name.startswith('check_prime_'):
        return exec_check_prime_test(sim, case)
    elif case.name.startswith('key_from_pq_'):
        return exec_key_from_pq_test(sim, case)
    else:
        raise ValueError(f"Unknown case type: {case.name}")


def exec_cofactor_test(sim: OtbnSimulator, case: TestCase) -> dict:
    """执行单个 COFACTOR 测试并返回实际结果。"""
    bits = case.inputs['bits']
    cofactor = case.inputs['cofactor']
    expected_n = case.expected['n']

    plen = plen_for_bits(bits)
    if bits == 2048:
        mode = MODE_COFACTOR_RSA_2048
    elif bits == 3072:
        mode = MODE_COFACTOR_RSA_3072
    elif bits == 4096:
        mode = MODE_COFACTOR_RSA_4096
    else:
        raise ValueError(f"Unsupported RSA bits: {bits}")

    actual_n, actual_d = run_otbn_keygen_cofactor(sim, expected_n, cofactor,
                                                  mode, plen)
    return {'n': actual_n, 'd': actual_d}


def make_check_prime_case(name: str, bits: int, pass_check: bool) -> TestCase:
    """构造一个 CHECK_PRIME 模式测试用例。"""
    candidate = generate_prime_candidate(bits, pass_check)
    return TestCase(
        name=name,
        inputs={'bits': bits, 'candidate': candidate, 'pass_check': pass_check},
        expected={'pass': pass_check}
    )


def exec_check_prime_test(sim: OtbnSimulator, case: TestCase) -> dict:
    """执行单个 CHECK_PRIME 测试并返回实际结果。"""
    bits = case.inputs['bits']
    candidate = case.inputs['candidate']

    plen = plen_for_bits(bits)
    if bits == 2048:
        mode = MODE_CHECK_PRIME_RSA_2048
    elif bits == 3072:
        mode = MODE_CHECK_PRIME_RSA_3072
    elif bits == 4096:
        mode = MODE_CHECK_PRIME_RSA_4096
    else:
        raise ValueError(f"Unsupported RSA bits: {bits}")

    passed = run_otbn_check_prime(sim, candidate, mode, plen)
    return {'pass': passed}


def make_key_from_pq_case(name: str, bits: int) -> TestCase:
    """构造一个 KEY_FROM_PQ 模式测试用例。"""
    p, q = generate_prime_pair(bits)
    n = p * q
    d = derive_d(p, q)
    return TestCase(
        name=name,
        inputs={'bits': bits, 'p': p, 'q': q},
        expected={'n': n, 'd': d}
    )


def exec_key_from_pq_test(sim: OtbnSimulator, case: TestCase) -> dict:
    """执行单个 KEY_FROM_PQ 测试并返回实际结果。"""
    bits = case.inputs['bits']
    p = case.inputs['p']
    q = case.inputs['q']

    plen = plen_for_bits(bits)
    if bits == 2048:
        mode = MODE_KEY_FROM_PQ_RSA_2048
    elif bits == 3072:
        mode = MODE_KEY_FROM_PQ_RSA_3072
    elif bits == 4096:
        mode = MODE_KEY_FROM_PQ_RSA_4096
    else:
        raise ValueError(f"Unsupported RSA bits: {bits}")

    actual_n, actual_d = run_otbn_key_from_pq(sim, p, q, mode, plen)
    return {'n': actual_n, 'd': actual_d}


def main() -> int:
    if not os.path.exists(ELF_PATH):
        print(f"ERROR: ELF not found: {ELF_PATH}")
        print("Please compile first:")
        print("  python3 util/otbn_build.py -o ls_otbn/rsa_keygen/ -a -v -n rsa_keygen \\\\")
        print("    ls_otbn/rsa_keygen/src/*.s")
        return 1

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('14_rsa_keygen')

    # COFACTOR 模式测试：给定 n 和 p，恢复 n 与 d
    runner.add(make_cofactor_case('cofactor_rsa2048_use_p', 2048, use_p=True))
    runner.add(make_cofactor_case('cofactor_rsa2048_use_q', 2048, use_p=False))
    runner.add(make_cofactor_case('cofactor_rsa3072_use_p', 3072, use_p=True))
    # RSA-4096 仿真较慢，视 CI/本地性能决定是否启用
    # runner.add(make_cofactor_case('cofactor_rsa4096_use_p', 4096, use_p=True))

    # CHECK_PRIME 模式测试：CPU 生成 candidate，OTBN 只测素性。
    # 2048-bit 在 ISS 上可在合理时间内完成；更大位宽仿真极慢，默认关闭。
    runner.add(make_check_prime_case('check_prime_rsa2048_pass', 2048, pass_check=True))
    runner.add(make_check_prime_case('check_prime_rsa2048_fail', 2048, pass_check=False))

    # KEY_FROM_PQ 模式测试：CPU 提供 p/q，OTBN 算 n/d。
    # 2048-bit 使用 Montgomery 模幂，ISS 仿真约数分钟；默认开启核心用例。
    runner.add(make_key_from_pq_case('key_from_pq_rsa2048', 2048))

    # 更大位宽仿真非常慢，CI/性能允许时再启用
    # runner.add(make_key_from_pq_case('key_from_pq_rsa3072', 3072))
    # runner.add(make_key_from_pq_case('key_from_pq_rsa4096', 4096))

    ok = runner.run_all(sim, exec_test)

    report_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'report.md')

    test_method_desc = (
        "本测试使用 **Python `sympy`** 生成 RSA 素数对 `(p, q)`，"
        "并计算黄金参考值：\n"
        "- `n = p * q`\n"
        "- `d = e^-1 mod LCM(p-1, q-1)`，其中 `e = 65537`\n\n"
        "覆盖三种工作模式：\n"
        "1. **COFACTOR**：给定 `n` 和一个因子 `p`（或 `q`），OTBN 恢复另一因子并推导 `d`\n"
        "2. **CHECK_PRIME**：CPU 提供 candidate，OTBN 执行 Miller-Rabin 素性检测\n"
        "3. **KEY_FROM_PQ**：CPU 直接提供 `p` 和 `q`，OTBN 计算 `n` 与 `d`\n\n"
        "测试流程：\n"
        "- Python 生成随机素数/候选数并计算期望值\n"
        "- 将对应 `mode` 与输入缓冲区写入 DMEM\n"
        "- 运行 OTBN ISS 仿真器执行 `rsa_keygen` 固件\n"
        "- 从 DMEM 读取输出并与 Python 参考值逐 limb 对比"
    )

    dmem_layout = (
        "DMEM 布局（不同模式下缓冲区复用）：\n\n"
        "| Address | Symbol       | Size  | Description |\n"
        "|---------|--------------|-------|-------------|\n"
        "| 0x000   | rsa_n / rsa_p | 512 B | COFACTOR/KEY_FROM_PQ 输出 n；CHECK_PRIME/KEY_FROM_PQ 输入 p |\n"
        "| 0x200   | rsa_d / rsa_q | 512 B | COFACTOR/KEY_FROM_PQ 输出 d；KEY_FROM_PQ 输入 q |\n"
        "| 0x400   | rsa_cofactor  | 512 B | COFACTOR 模式下的已知因子 p 或 q |\n"
        "| 0x720   | mode          | 4 B   | 操作模式 |\n"
        "| 0x740   | status        | 4 B   | CHECK_PRIME 结果（PASS/FAIL）|"
    )

    mode_table = (
        "| Mode                 | Value | Use |\n"
        "|----------------------|-------|-----|\n"
        "| COFACTOR_RSA_2048    | 0x34e | 2048-bit n, 4-limb prime |\n"
        "| COFACTOR_RSA_3072    | 0x0db | 3072-bit n, 6-limb prime |\n"
        "| COFACTOR_RSA_4096    | 0x794 | 4096-bit n, 8-limb prime |\n"
        "| CHECK_PRIME_RSA_2048 | 0x48e | 2048-bit candidate prime |\n"
        "| CHECK_PRIME_RSA_3072 | 0x018 | 3072-bit candidate prime |\n"
        "| CHECK_PRIME_RSA_4096 | 0x442 | 4096-bit candidate prime |\n"
        "| KEY_FROM_PQ_RSA_2048 | 0x3aa | 2048-bit p/q -> n/d |\n"
        "| KEY_FROM_PQ_RSA_3072 | 0x005 | 3072-bit p/q -> n/d |\n"
        "| KEY_FROM_PQ_RSA_4096 | 0x3fd | 4096-bit p/q -> n/d |"
    )

    manual_test_guide = (
        "用户可脱离 Python 脚本，直接用 OTBN 仿真器手动验证单个用例。\n\n"
        "**Step 1 — 编译固件**\n"
        "```bash\n"
        "python3 util/otbn_build.py -o ls_otbn/rsa_keygen/ -a -v -n rsa_keygen \\\\\n"
        "  ls_otbn/rsa_keygen/src/*.s\n"
        "```\n\n"
        "**Step 2a — COFACTOR 模式示例（RSA-2048）**\n"
        "```python\n"
        "from test_framework import OtbnSimulator\n"
        "sim = OtbnSimulator('ls_otbn/rsa_keygen/rsa_keygen.elf')\n"
        "sim.write_u32(0x720, 0x34e)         # mode = COFACTOR_RSA_2048\n"
        "sim.write_int_as_limbs(0x0, n, 8)   # n, 8 limbs\n"
        "sim.write_int_as_limbs(0x400, p, 4) # cofactor p, 4 limbs\n"
        "sim.run()\n"
        "out_n = sim.read_int_from_limbs(0x0, 8)\n"
        "out_d = sim.read_int_from_limbs(0x200, 8)\n"
        "print(out_n == n, out_d == d)\n"
        "```\n\n"
        "**Step 2b — CHECK_PRIME 模式示例（RSA-2048）**\n"
        "```python\n"
        "sim.write_u32(0x720, 0x48e)         # mode = CHECK_PRIME_RSA_2048\n"
        "sim.write_int_as_limbs(0x0, candidate, 4)  # candidate, 4 limbs\n"
        "sim.run()\n"
        "status = sim.read_u32(0x740)\n"
        "print(status == 0xFFFFFFFF)  # PASS\n"
        "```\n\n"
        "**Step 2c — KEY_FROM_PQ 模式示例（RSA-2048）**\n"
        "```python\n"
        "sim.write_u32(0x720, 0x3aa)         # mode = KEY_FROM_PQ_RSA_2048\n"
        "sim.write_int_as_limbs(0x0, p, 4)   # p, 4 limbs\n"
        "sim.write_int_as_limbs(0x200, q, 4) # q, 4 limbs\n"
        "sim.run()\n"
        "out_n = sim.read_int_from_limbs(0x0, 8)\n"
        "out_d = sim.read_int_from_limbs(0x200, 8)\n"
        "print(out_n == n, out_d == d)\n"
        "```"
    )

    runner.generate_markdown_report(
        output_path=report_path,
        test_method_desc=test_method_desc,
        manual_test_guide=manual_test_guide,
        dmem_layout=dmem_layout + "\n\n" + mode_table,
        show_all_io=True,
    )

    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
