#!/usr/bin/env python3
"""
EC_POINT_P256 测试脚本。

用 Python ecdsa 库定义的 SECP256R1 曲线作为黄金参考，
与 OTBN 固件输出对比验证核心 ECC 运算。
"""

import sys
import os
import random

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator, TestCase, TestRunner

from ecdsa.ellipticcurve import CurveFp, Point

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ecc_p256.elf')

# P-256 curve parameters
P256_P = 0xFFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
P256_A = 0xFFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFC
P256_B = 0x5AC635D8AA3A93E7B3EBBD55769886BC651D06B0CC53B0F63BCE3C3E27D2604B
P256_N = 0xFFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551
P256_GX = 0x6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296
P256_GY = 0x4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5

p256_curve = CurveFp(P256_P, P256_A, P256_B, P256_N)
P256_G = Point(p256_curve, P256_GX, P256_GY)

# DMEM 布局（由 linker 决定：p256_base.s 的 curve params 在 .data 占 0x00-0xDF，
# main.s 的 .bss 从 0xE0 开始）
ADDR_MODE = 0xE0
ADDR_CURVE_ID = 0xE4
ADDR_OK = 0xE8
ADDR_SCALAR_D = 0x100
ADDR_SCALAR_U = 0x140
ADDR_X = 0x180
ADDR_Y = 0x1A0
ADDR_POINT_Q_X = 0x1C0
ADDR_POINT_Q_Y = 0x1E0

# P256 模式常量（与 main.s 中 .equ 定义一致）
MODE_SCALAR_MULT = 1
MODE_POINT_ADD = 2
MODE_DOUBLE_SCALAR = 3
MODE_CURVE_INIT = 4
MODE_BASE_MULT = 5
CURVE_ID_P256 = 0x100


def run_otbn_base_mult(sim: OtbnSimulator, d: int) -> tuple:
    """运行 OTBN P256 base mult: R = d * G。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_BASE_MULT)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P256)

    # scalar_d 是 64 字节缓冲区（32 字节数据 + 32 字节零填充）
    sim.write_u256(ADDR_SCALAR_D, d)
    sim.write_u256(ADDR_SCALAR_D + 32, 0)

    sim.run()

    x = sim.read_u256(ADDR_X)
    y = sim.read_u256(ADDR_Y)
    return x, y


def run_otbn_scalar_mult(sim: OtbnSimulator, d: int, sx: int, sy: int) -> tuple:
    """运行 OTBN P256 scalar mult: R = d * S。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_SCALAR_MULT)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P256)

    sim.write_u256(ADDR_SCALAR_D, d)
    sim.write_u256(ADDR_SCALAR_D + 32, 0)
    sim.write_u256(ADDR_X, sx)
    sim.write_u256(ADDR_Y, sy)

    sim.run()

    x = sim.read_u256(ADDR_X)
    y = sim.read_u256(ADDR_Y)
    return x, y


def run_otbn_point_add(sim: OtbnSimulator, s1x: int, s1y: int, s2x: int, s2y: int) -> tuple:
    """运行 OTBN P256 point add: R = S1 + S2。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_POINT_ADD)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P256)

    sim.write_u256(ADDR_X, s1x)
    sim.write_u256(ADDR_Y, s1y)
    sim.write_u256(ADDR_POINT_Q_X, s2x)
    sim.write_u256(ADDR_POINT_Q_Y, s2y)

    sim.run()

    x = sim.read_u256(ADDR_X)
    y = sim.read_u256(ADDR_Y)
    return x, y


def run_otbn_curve_init(sim: OtbnSimulator, curve_id: int = CURVE_ID_P256) -> int:
    """运行 OTBN P256 curve init。返回 ok 值。"""
    sim.write_u32(ADDR_MODE, MODE_CURVE_INIT)
    sim.write_u32(ADDR_CURVE_ID, curve_id)

    sim.run()

    return sim.read_u32(ADDR_OK)


def run_otbn_double_scalar(sim: OtbnSimulator, d: int, u: int, sx: int, sy: int, q1x: int, q1y: int) -> tuple:
    """运行 OTBN P256 double scalar: R = d*S + u*Q。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_DOUBLE_SCALAR)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P256)

    sim.write_u256(ADDR_SCALAR_D, d)
    sim.write_u256(ADDR_SCALAR_D + 32, 0)
    sim.write_u256(ADDR_SCALAR_U, u)
    sim.write_u256(ADDR_SCALAR_U + 32, 0)
    sim.write_u256(ADDR_X, sx)
    sim.write_u256(ADDR_Y, sy)
    sim.write_u256(ADDR_POINT_Q_X, q1x)
    sim.write_u256(ADDR_POINT_Q_Y, q1y)

    sim.run()

    x = sim.read_u256(ADDR_X)
    y = sim.read_u256(ADDR_Y)
    return x, y


def make_test_case(name: str, test_fn, inputs: dict, expected: dict) -> TestCase:
    return TestCase(name=name, inputs=inputs, expected=expected)


def exec_test(sim: OtbnSimulator, case: TestCase) -> dict:
    test_type = case.inputs.get('type')
    if test_type == 'base_mult':
        d = case.inputs['d']
        x, y = run_otbn_base_mult(sim, d)
        return {'x': x, 'y': y}
    elif test_type == 'scalar_mult':
        d = case.inputs['d']
        sx, sy = case.inputs['sx'], case.inputs['sy']
        x, y = run_otbn_scalar_mult(sim, d, sx, sy)
        return {'x': x, 'y': y}
    elif test_type == 'point_add':
        s1x, s1y = case.inputs['s1x'], case.inputs['s1y']
        s2x, s2y = case.inputs['s2x'], case.inputs['s2y']
        x, y = run_otbn_point_add(sim, s1x, s1y, s2x, s2y)
        return {'x': x, 'y': y}
    elif test_type == 'curve_init':
        ok = run_otbn_curve_init(sim)
        return {'ok': ok}
    elif test_type == 'curve_init_invalid':
        ok = run_otbn_curve_init(sim, curve_id=0x999)
        return {'ok': ok}
    elif test_type == 'double_scalar':
        d = case.inputs['d']
        u = case.inputs['u']
        sx, sy = case.inputs['sx'], case.inputs['sy']
        q1x, q1y = case.inputs['q1x'], case.inputs['q1y']
        x, y = run_otbn_double_scalar(sim, d, u, sx, sy, q1x, q1y)
        return {'x': x, 'y': y}
    return {}


def main() -> int:
    if not os.path.exists(ELF_PATH):
        print(f"ERROR: ELF not found: {ELF_PATH}")
        print("Please compile first:")
        print("  python3 util/otbn_build.py -o ls_otbn/07_ecc_p256/ -a -v -n ecc_p256 \\")
        print("    ls_otbn/07_ecc_p256/src/main.s ls_otbn/07_ecc_p256/src/p256_base.s")
        return 1

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('07_ecc_p256')

    # Test 1: CurveInit
    runner.add(make_test_case('curve_init', None,
                              {'type': 'curve_init'},
                              {'ok': 1}))

    # Test 2: CurveInit with invalid curve_id
    runner.add(make_test_case('curve_init_invalid', None,
                              {'type': 'curve_init_invalid'},
                              {'ok': 0}))

    # Test 3: BaseMult with d=1 (should return G)
    runner.add(make_test_case('base_mult_d1', None,
                              {'type': 'base_mult', 'd': 1},
                              {'x': P256_GX, 'y': P256_GY}))

    # Test 4: BaseMult with random scalar
    d = random.randrange(1, P256_N)
    R = P256_G * d
    runner.add(make_test_case('base_mult_rand', None,
                              {'type': 'base_mult', 'd': d},
                              {'x': R.x(), 'y': R.y()}))

    # Test 6: BaseMult with another random scalar
    d2 = random.randrange(1, P256_N)
    R2 = P256_G * d2
    runner.add(make_test_case('base_mult_rand2', None,
                              {'type': 'base_mult', 'd': d2},
                              {'x': R2.x(), 'y': R2.y()}))

    # Test 7: ScalarMult with random point
    d3 = random.randrange(1, P256_N)
    k = random.randrange(1, P256_N)
    S = P256_G * k
    R3 = S * d3
    runner.add(make_test_case('scalar_mult_rand', None,
                              {'type': 'scalar_mult', 'd': d3, 'sx': S.x(), 'sy': S.y()},
                              {'x': R3.x(), 'y': R3.y()}))

    # Test 8: PointAdd G + G = 2G
    R4 = P256_G + P256_G
    runner.add(make_test_case('point_add_g_g', None,
                              {'type': 'point_add', 's1x': P256_GX, 's1y': P256_GY,
                               's2x': P256_GX, 's2y': P256_GY},
                              {'x': R4.x(), 'y': R4.y()}))

    # Test 9: DoubleScalar d*G + u*G = (d+u)*G
    d5 = random.randrange(1, P256_N)
    u5 = random.randrange(1, P256_N)
    R5 = P256_G * ((d5 + u5) % P256_N)
    runner.add(make_test_case('double_scalar', None,
                              {'type': 'double_scalar', 'd': d5, 'u': u5,
                               'sx': P256_GX, 'sy': P256_GY,
                               'q1x': P256_GX, 'q1y': P256_GY},
                              {'x': R5.x(), 'y': R5.y()}))

    ok = runner.run_all(sim, exec_test)

    report_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'report.md')

    test_method_desc = (
        "本测试使用 **Python `ecdsa` 库自定义的 SECP256R1 曲线** 作为黄金参考，"
        "与 OTBN 固件 `EC_POINT_*_P256` 的计算结果进行逐 bit 对比。\n\n"
        "P-256 曲线参数（与 NIST SP 800-186 一致）：\n"
        "- p = 0xFFFFFFFF...FFFFFFFFFFFFFFFF\n"
        "- a = 0xFFFFFFFF...FFFFFFFC\n"
        "- b = 0x5AC635D8...7D2604B\n"
        "- Gx = 0x6B17D1F2...98C296\n"
        "- Gy = 0x4FE342E2...F51F5\n\n"
        "测试流程：\n"
        "1. Python 使用 ecdsa 库计算参考结果\n"
        "2. 将输入写入 DMEM，运行 OTBN 对应模式\n"
        "3. 读取 OTBN 输出与 Python 参考值对比\n"
        "4. 断言相等，否则标记为 FAIL"
    )

    dmem_layout = (
        "| Address | Symbol | Size | Description |\n"
        "|---------|--------|------|-------------|\n"
        "| 0x0E0   | mode   | 4 B  | 操作模式 |\n"
        "| 0x0E4   | curve_id | 4 B | 曲线标识 (0x100 = P256) |\n"
        "| 0x0E8   | ok     | 4 B  | 状态返回值 |\n"
        "| 0x100   | scalar_d | 64 B | 标量 d（前 32 字节有效） |\n"
        "| 0x140   | scalar_u | 64 B | 标量 u（前 32 字节有效） |\n"
        "| 0x180   | x      | 32 B | 点坐标 x |\n"
        "| 0x1A0   | y      | 32 B | 点坐标 y |\n"
        "| 0x1C0   | point_q_x | 32 B | 第二个点 Q 的 x |\n"
        "| 0x1E0   | point_q_y | 32 B | 第二个点 Q 的 y |"
    )

    runner.generate_markdown_report(
        output_path=report_path,
        test_method_desc=test_method_desc,
        dmem_layout=dmem_layout,
        show_all_io=True,
    )

    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
