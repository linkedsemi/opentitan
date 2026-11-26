#!/usr/bin/env python3
"""
RSA 通用模幂固件：1024 / 1536 位模长档测试。

覆盖 OTBN_FW_HANDOFF.md §4 的验收判据：
  1. N128B_* / N192B_*  —— 新增 4/6-limb 档主用例
  2. N256B_random      —— 现有 8-limb 档回归
  3. 384 B / 512 B      —— 现有 12/16-limb 档回归（Python 参考向量）
  4. 未知 mode          —— 必须仍触发 unimp

DMEM 布局与 run_rsa_modexp.s 的 .bss/.scratchpad 一致（由
`riscv32-unknown-elf-nm -n rsa_modexp_modes.elf` 得到）：
  mode   0x000
  n      0x020  (512 B)
  d      0x220  (512 B)
  inout  0x420  (512 B)
  m0d    0x620  (32 B)
  RR     0xc00  (512 B, scratchpad)
  work   0xe00  (512 B, scratchpad)
"""

import argparse
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))

from test_framework import OtbnSimulator, TestCase, TestRunner  # noqa: E402

ELF_PATH = os.path.join(HERE, 'rsa_modexp_modes.elf')
VECTOR_PATH = os.path.join(HERE, 'modexp_test_vectors.txt')

# DMEM 地址（见文件头注释）
ADDR_MODE = 0x000
ADDR_N = 0x020
ADDR_D = 0x220
ADDR_INOUT = 0x420

# 模长 -> mode 常量（与 run_rsa_modexp.s 的 .equ 一致）
MODE_BY_BYTES = {
    128: 0x2a7,   # MODE_RSA_1024_MODEXP (新增)
    192: 0x7c3,   # MODE_RSA_1536_MODEXP (新增)
    256: 0x76b,   # MODE_RSA_2048_MODEXP
    384: 0x378,   # MODE_RSA_3072_MODEXP
    512: 0x70b,   # MODE_RSA_4096_MODEXP
}

UNKNOWN_MODE = 0x5a5

LINE_RE = re.compile(r'^(n_be|base_be|exp_be|out_be)\s*=\s*([0-9a-fA-F]+)$')


def load_vectors(path):
    """解析 modexp_test_vectors.txt -> [(tag, nbytes, n, base, exp, out), ...]。"""
    cases = []
    tag = None
    vals = {}
    order = ('n_be', 'base_be', 'exp_be', 'out_be')

    def flush():
        if tag is None:
            return
        missing = [k for k in order if k not in vals]
        if missing:
            raise ValueError(f'{tag}: missing {missing}')
        nbytes = len(vals['n_be']) // 2
        cases.append((tag, nbytes,
                      int(vals['n_be'], 16),
                      int(vals['base_be'], 16),
                      int(vals['exp_be'], 16),
                      int(vals['out_be'], 16)))

    with open(path, 'r', encoding='utf-8') as f:
        for raw in f:
            line = raw.strip()
            if not line:
                continue
            if line.startswith('#'):
                flush()
                tag = line[1:].split('(')[0].strip()
                vals = {}
                continue
            m = LINE_RE.match(line)
            if not m:
                raise ValueError(f'unexpected line: {line!r}')
            vals[m.group(1)] = m.group(2)
    flush()
    return cases


def write_operand(sim, addr, value, nbytes, field_bytes=512):
    """把大整数按小端 limb 序写入 DMEM，并把整个字段预先清零。"""
    sim.write_bytes(addr, b'\x00' * field_bytes)
    nlimbs = nbytes // 32
    mask = (1 << 256) - 1
    for i in range(nlimbs):
        sim.write_u256(addr + i * 32, (value >> (256 * i)) & mask)


def run_otbn_modexp(sim, n, base, exp, nbytes):
    """按模长选择 mode，跑一次固件，返回 (result, insn_count)。"""
    mode = MODE_BY_BYTES[nbytes]
    sim.write_u32(ADDR_MODE, mode)
    write_operand(sim, ADDR_N, n, nbytes)
    write_operand(sim, ADDR_D, exp, nbytes)
    write_operand(sim, ADDR_INOUT, base, nbytes)

    insn_count = sim.run()

    nlimbs = nbytes // 32
    result = 0
    for i in range(nlimbs):
        val = sim.read_u256(ADDR_INOUT + i * 32)
        if val is not None:
            result |= val << (256 * i)
    return result, insn_count


def make_case(tag, n, base, exp, nbytes):
    expected = pow(base, exp, n)
    return TestCase(
        name=tag,
        inputs={'nbytes': nbytes, 'mode': MODE_BY_BYTES[nbytes],
                'n': n, 'base': base, 'exp': exp},
        expected={'result': expected},
    )


def exec_test(sim, case):
    n = case.inputs['n']
    base = case.inputs['base']
    exp = case.inputs['exp']
    nbytes = case.inputs['nbytes']
    result, insns = run_otbn_modexp(sim, n, base, exp, nbytes)
    return {'result': result, 'insn_count': insns}


def make_regression_case(tag, bits, seed):
    """为现有 384/512 字节档生成确定性向量（奇数模数即可走 Montgomery）。"""
    rng = random.Random(seed)
    n = rng.getrandbits(bits) | (1 << (bits - 1)) | 1
    base = rng.randrange(2, n - 1)
    exp = rng.randrange(1 << (bits - 1), n)
    return make_case(tag, n, base, exp, bits // 8)


def check_unknown_mode(sim_factory):
    """未知 mode 必须 unimp（ERR_BITS 非零 -> RuntimeError）。"""
    case = TestCase(name='unknown_mode_unimp', inputs={'mode': UNKNOWN_MODE},
                    expected={'error': True})
    sim = sim_factory()
    sim.write_u32(ADDR_MODE, UNKNOWN_MODE)
    try:
        sim.run()
        case.passed = False
        case.error_msg = 'unknown mode did not raise ERR_BITS'
    except RuntimeError as e:
        case.passed = True
        case.actual = {'error': str(e)}
    return case


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--with-legacy', action='store_true',
                    help='额外跑 384/512 B 档回归（Python ISS 下耗时很长）')
    ap.add_argument('--only', metavar='TAG[,TAG...]',
                    help='只跑指定 tag（便于单点复验）')
    args = ap.parse_args()
    only = set(args.only.split(',')) if args.only else None

    if not os.path.exists(ELF_PATH):
        print(f'ERROR: ELF not found: {ELF_PATH}')
        print('Please compile first:')
        print('  python3 util/otbn_build.py -o ls_otbn/14_rsa_modexp_modes/ -a -v '
              '-n rsa_modexp_modes \\')
        print('    ls_otbn/14_rsa_modexp_modes/src/run_rsa_modexp.s \\')
        print('    ls_otbn/14_rsa_modexp_modes/src/modexp.s \\')
        print('    ls_otbn/14_rsa_modexp_modes/src/montmul.s')
        return 1

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('14_rsa_modexp_modes')

    # 1. 固定向量（8 组：128/192/256 B + 5 个 128 B 边界）
    for tag, nbytes, n, base, exp, out in load_vectors(VECTOR_PATH):
        if only and tag not in only:
            continue
        if nbytes not in MODE_BY_BYTES:
            raise ValueError(f'{tag}: unsupported modulus size {nbytes} B')
        if pow(base, exp, n) != out:
            raise ValueError(f'{tag}: vector file is inconsistent with pow()')
        runner.add(make_case(tag, n, base, exp, nbytes))

    # 2. 现有 384/512 B 档回归（可选：ISS 下 512 B 一次需小时级）
    if args.with_legacy:
        for tag in ('N384B_regression', 'N512B_regression'):
            if only and tag not in only:
                continue
            bits = 3072 if tag.startswith('N384') else 4096
            runner.add(make_regression_case(tag, bits, bits // 8))

    ok = runner.run_all(sim, exec_test)

    # 3. 未知 mode 仍然失败（需要干净的仿真器状态）
    extra = check_unknown_mode(lambda: OtbnSimulator(ELF_PATH))
    runner.cases.append(extra)
    if extra.passed:
        runner.passed += 1
        print(f'[PASS] {extra.name}')
    else:
        runner.failed += 1
        print(f'[FAIL] {extra.name}\n  {extra.error_msg}')

    ok = ok and extra.passed
    runner.report()

    runner.generate_markdown_report(
        # --only 是单点复验，避免覆盖完整套件生成的 report.md
        output_path=None if only else os.path.join(HERE, 'report.md'),
        test_method_desc=(
            '向量来源：`modexp_test_vectors.txt`（`gen_modexp_vectors.py` 可复算），'
            '期望值同时用 Python `pow(base, exp, n)` 交叉校验。\n\n'
            '模长到固件 mode 的映射：128 B -> `0x2a7` (4 limbs)，'
            '192 B -> `0x7c3` (6 limbs)，256 B -> `0x76b` (8 limbs)，'
            '384 B -> `0x378` (12 limbs)，512 B -> `0x70b` (16 limbs)。\n\n'
            + ('384/512 B 回归：**已包含**。\n\n' if args.with_legacy
               else '384/512 B 回归：未包含（`--with-legacy` 开启；'
                    'ISS 下 512 B 单次为小时级）。\n\n')
            + '额外用例：未知 mode `0x5a5` 必须触发 `unimp`。'
        ),
        dmem_layout=(
            '| Address | Symbol | Size | Description |\n'
            '|---------|--------|------|-------------|\n'
            '| 0x000 | mode  | 4 B   | 操作模式 |\n'
            '| 0x020 | n     | 512 B | 模数（小端 limb 序，仅写 N*32 B） |\n'
            '| 0x220 | d     | 512 B | 指数 |\n'
            '| 0x420 | inout | 512 B | 输入底数 / 输出结果 |\n'
            '| 0x620 | m0d   | 32 B  | Montgomery 常数 m0\' |\n'
            '| 0xc00 | RR    | 512 B | Montgomery 常数 RR（scratchpad） |\n'
            '| 0xe00 | work_buf | 512 B | 中间结果（scratchpad） |'
        ),
        manual_test_guide=(
            '```python\n'
            'from test_framework import OtbnSimulator\n'
            'sim = OtbnSimulator("ls_otbn/14_rsa_modexp_modes/rsa_modexp_modes.elf")\n'
            'sim.write_u32(0x000, 0x2a7)      # MODE_RSA_1024_MODEXP\n'
            'sim.write_u256(0x020, 11)        # n  (4 limbs，128 B)\n'
            'sim.write_u256(0x220, 5)         # d\n'
            'sim.write_u256(0x420, 3)         # inout = base\n'
            'sim.run()\n'
            'print(sim.read_u256(0x420))      # pow(3, 5, 11) = 1\n'
            '```'
        ),
        show_all_io=True,
    )
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
