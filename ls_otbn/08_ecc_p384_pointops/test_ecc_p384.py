#!/usr/bin/env python3
"""
EC_POINT_P384 测试脚本。

用 Python ecdsa 库定义的 SECP384R1 曲线作为黄金参考，
与 OTBN 固件输出对比验证核心 ECC 运算。
"""

import sys
import os
import random

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator, TestCase, TestRunner

from ecdsa.ellipticcurve import CurveFp, Point

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ecc_p384.elf')

# P-384 curve parameters (from NIST SP 800-186)
P384_P = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFF
P384_A = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFC
P384_B = 0xB3312FA7E23EE7E4988E056BE3F82D19181D9C6EFE8141120314088F5013875AC656398D8A2ED19D2A85C8EDD3EC2AEF
P384_N = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7634D81F4372DDF581A0DB248B0A77AECEC196ACCC52973
P384_GX = 0xAA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7
P384_GY = 0x3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F

p384_curve = CurveFp(P384_P, P384_A, P384_B, P384_N)
P384_G = Point(p384_curve, P384_GX, P384_GY)

# DMEM 布局（由 linker 决定，从编译日志提取）
ADDR_MODE = 0x140
ADDR_CURVE_ID = 0x144
ADDR_OK = 0x148
ADDR_SCALAR_D = 0x160
ADDR_SCALAR_U = 0x1A0
ADDR_PX = 0x1E0
ADDR_PY = 0x220
ADDR_QX = 0x260
ADDR_QY = 0x2A0
ADDR_RX = 0x2E0
ADDR_RY = 0x320

MODE_SCALAR_MULT = 1
MODE_POINT_ADD = 2
MODE_DOUBLE_SCALAR = 3
MODE_CURVE_INIT = 4
MODE_BASE_MULT = 5
CURVE_ID_P384 = 0x200


def write_u384(sim: OtbnSimulator, addr: int, value: int) -> None:
    """将 384-bit 整数写入 DMEM（64 字节对齐，高 128 bit 为零）。"""
    low = value & ((1 << 256) - 1)
    high = (value >> 256) & ((1 << 128) - 1)
    sim.write_u256(addr, low)
    sim.write_u256(addr + 32, high)


def read_u384(sim: OtbnSimulator, addr: int) -> int:
    """从 DMEM 读取 384-bit 整数（64 字节对齐）。"""
    low = sim.read_u256(addr)
    high = sim.read_u256(addr + 32)
    return low | (high << 256)


def run_otbn_base_mult(sim: OtbnSimulator, d: int) -> tuple:
    """运行 OTBN P384 base mult: R = d * G。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_BASE_MULT)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P384)
    write_u384(sim, ADDR_SCALAR_D, d)
    sim.run()
    x = read_u384(sim, ADDR_RX)
    y = read_u384(sim, ADDR_RY)
    return x, y


def run_otbn_scalar_mult(sim: OtbnSimulator, d: int, sx: int, sy: int) -> tuple:
    """运行 OTBN P384 scalar mult: R = d * S。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_SCALAR_MULT)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P384)
    write_u384(sim, ADDR_SCALAR_D, d)
    write_u384(sim, ADDR_PX, sx)
    write_u384(sim, ADDR_PY, sy)
    sim.run()
    x = read_u384(sim, ADDR_RX)
    y = read_u384(sim, ADDR_RY)
    return x, y


def run_otbn_point_add(sim: OtbnSimulator, s1x: int, s1y: int, s2x: int, s2y: int) -> tuple:
    """运行 OTBN P384 point add: R = S1 + S2。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_POINT_ADD)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P384)
    write_u384(sim, ADDR_PX, s1x)
    write_u384(sim, ADDR_PY, s1y)
    write_u384(sim, ADDR_QX, s2x)
    write_u384(sim, ADDR_QY, s2y)
    sim.run()
    x = read_u384(sim, ADDR_RX)
    y = read_u384(sim, ADDR_RY)
    return x, y


def run_otbn_curve_init(sim: OtbnSimulator, curve_id: int = CURVE_ID_P384) -> int:
    """运行 OTBN P384 curve init。返回 ok 值。"""
    sim.write_u32(ADDR_MODE, MODE_CURVE_INIT)
    sim.write_u32(ADDR_CURVE_ID, curve_id)
    sim.run()
    return sim.read_u32(ADDR_OK)


def run_otbn_double_scalar(sim: OtbnSimulator, d: int, u: int, sx: int, sy: int, q1x: int, q1y: int) -> tuple:
    """运行 OTBN P384 double scalar: R = d*S + u*Q。返回 (x, y)。"""
    sim.write_u32(ADDR_MODE, MODE_DOUBLE_SCALAR)
    sim.write_u32(ADDR_CURVE_ID, CURVE_ID_P384)

    write_u384(sim, ADDR_SCALAR_D, d)
    write_u384(sim, ADDR_SCALAR_U, u)
    write_u384(sim, ADDR_PX, sx)
    write_u384(sim, ADDR_PY, sy)
    write_u384(sim, ADDR_QX, q1x)
    write_u384(sim, ADDR_QY, q1y)

    sim.run()

    x = read_u384(sim, ADDR_RX)
    y = read_u384(sim, ADDR_RY)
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
        print("  python3 util/otbn_build.py -o ls_otbn/08_ecc_p384/ -a -v -n ecc_p384 \\")
        print("    ls_otbn/08_ecc_p384/src/main.s ls_otbn/08_ecc_p384/src/p384_base.s ls_otbn/08_ecc_p384/src/p384_internal_mult.s")
        return 1

    sim = OtbnSimulator(ELF_PATH)
    runner = TestRunner('08_ecc_p384')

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
                              {'x': P384_GX, 'y': P384_GY}))

    # Test 4: BaseMult with d=0
    runner.add(make_test_case('base_mult_d0', None,
                              {'type': 'base_mult', 'd': 0},
                              {'x': 0, 'y': 0}))

    # Test 5: BaseMult with random scalar
    d = random.randrange(1, P384_N)
    R = P384_G * d
    runner.add(make_test_case('base_mult_rand', None,
                              {'type': 'base_mult', 'd': d},
                              {'x': R.x(), 'y': R.y()}))

    # Test 6: BaseMult with another random scalar
    d2 = random.randrange(1, P384_N)
    R2 = P384_G * d2
    runner.add(make_test_case('base_mult_rand2', None,
                              {'type': 'base_mult', 'd': d2},
                              {'x': R2.x(), 'y': R2.y()}))

    # Test 7: ScalarMult with random point
    d3 = random.randrange(1, P384_N)
    k = random.randrange(1, P384_N)
    S = P384_G * k
    R3 = S * d3
    runner.add(make_test_case('scalar_mult_rand', None,
                              {'type': 'scalar_mult', 'd': d3, 'sx': S.x(), 'sy': S.y()},
                              {'x': R3.x(), 'y': R3.y()}))

    # Test 8: PointAdd G + G = 2G
    R4 = P384_G + P384_G
    runner.add(make_test_case('point_add_g_g', None,
                              {'type': 'point_add', 's1x': P384_GX, 's1y': P384_GY,
                               's2x': P384_GX, 's2y': P384_GY},
                              {'x': R4.x(), 'y': R4.y()}))

    # Test 9: DoubleScalar d*G + u*G = (d+u)*G
    d5 = random.randrange(1, P384_N)
    u5 = random.randrange(1, P384_N)
    R5 = P384_G * ((d5 + u5) % P384_N)
    runner.add(make_test_case('double_scalar', None,
                              {'type': 'double_scalar', 'd': d5, 'u': u5,
                               'sx': P384_GX, 'sy': P384_GY,
                               'q1x': P384_GX, 'q1y': P384_GY},
                              {'x': R5.x(), 'y': R5.y()}))

    ok = runner.run_all(sim, exec_test)

    report_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'report.md')

    test_method_desc = (
        "本测试使用 **Python `ecdsa` 库自定义的 SECP384R1 曲线** 作为黄金参考，"
        "与 OTBN 固件 `EC_POINT_*_P384` 的计算结果进行逐 bit 对比。\n\n"
        "P-384 曲线参数（与 NIST SP 800-186 一致）：\n"
        "- p = 0xFFFFFFFFFFFFFFFF...FFFFFFFF\n"
        "- a = 0xFFFFFFFFFFFFFFFF...FFFFFFFC\n"
        "- b = 0xB3312FA7...3EC2AEF\n"
        "- Gx = 0xAA87CA22...2760AB7\n"
        "- Gy = 0x3617DE4A...90EA0E5F\n\n"
        "测试流程：\n"
        "1. Python 使用 ecdsa 库计算参考结果\n"
        "2. 将输入写入 DMEM，运行 OTBN 对应模式\n"
        "3. 读取 OTBN 输出与 Python 参考值对比\n"
        "4. 断言相等，否则标记为 FAIL"
    )

    dmem_layout = (
        "| Address | Symbol | Size | Description |\n"
        "|---------|--------|------|-------------|\n"
        "| 0x140   | mode   | 4 B  | 操作模式 |\n"
        "| 0x144   | curve_id | 4 B | 曲线标识 (0x200 = P384) |\n"
        "| 0x148   | ok     | 4 B  | 状态返回值 |\n"
        "| 0x160   | scalar_d | 64 B | 标量 d（前 48 字节有效） |\n"
        "| 0x1A0   | scalar_u | 64 B | 标量 u（前 48 字节有效） |\n"
        "| 0x1E0   | px     | 64 B | 输入点 S 坐标 x |\n"
        "| 0x220   | py     | 64 B | 输入点 S 坐标 y |\n"
        "| 0x260   | qx     | 64 B | 第二个点 Q 的 x |\n"
        "| 0x2A0   | qy     | 64 B | 第二个点 Q 的 y |\n"
        "| 0x2E0   | rx     | 64 B | 结果 x |\n"
        "| 0x320   | ry     | 64 B | 结果 y |"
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
