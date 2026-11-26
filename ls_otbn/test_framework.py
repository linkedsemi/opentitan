#!/usr/bin/env python3
"""
通用 OTBN 固件测试框架。

用法:
    1. 用 otbn_build.py 编译出 .elf 固件
    2. Python 脚本通过 OtbnSimulator 加载 .elf、写入 DMEM 输入、运行仿真
    3. 从 DMEM 读取输出，与 Python 黄金参考结果对比
"""

import sys
import os
import struct
import tempfile
import subprocess
from typing import Optional, List, Tuple
from datetime import datetime

# 添加 otbnsim 路径
_OTBNSIM_PATH = os.path.join(os.path.dirname(__file__), '..',
                             'hw', 'ip', 'otbn', 'dv', 'otbnsim')
sys.path.insert(0, _OTBNSIM_PATH)

from sim.standalonesim import StandaloneSim  # noqa: E402
from sim.load_elf import load_elf  # noqa: E402


class OtbnSimulator:
    """OTBN 固件仿真器封装，直接通过 Python API 运行。"""

    def __init__(self, elf_path: str):
        if not os.path.exists(elf_path):
            raise FileNotFoundError(f"ELF not found: {elf_path}")
        self.sim = StandaloneSim()
        self.exp_end = load_elf(self.sim, elf_path)

    def write_u32(self, addr: int, value: int):
        """向 DMEM 写入 32-bit 小端值。"""
        self.sim.state.dmem.store_u32(addr, value & 0xFFFFFFFF)
        self.sim.state.dmem.commit()

    def write_u256(self, addr: int, value: int):
        """向 DMEM 写入 256-bit 小端值（32 字节对齐）。"""
        self.sim.state.dmem.store_u256(addr, value & ((1 << 256) - 1))
        self.sim.state.dmem.commit()

    def write_bytes(self, addr: int, data: bytes):
        """向 DMEM 写入任意字节（按 32-bit word 对齐写入）。"""
        # 补齐到 4 字节边界
        pad = (4 - len(data) % 4) % 4
        data = data + b'\x00' * pad
        for i in range(0, len(data), 4):
            word = int.from_bytes(data[i:i + 4], 'little')
            self.sim.state.dmem.store_u32(addr + i, word)
        self.sim.state.dmem.commit()

    def write_int_as_limbs(self, addr: int, value: int, nlimbs: int):
        """将一个大整数拆分为 n 个 256-bit limb，小端写入 DMEM。"""
        mask = (1 << 256) - 1
        for i in range(nlimbs):
            limb = (value >> (256 * i)) & mask
            self.sim.state.dmem.store_u256(addr + i * 32, limb)
        self.sim.state.dmem.commit()

    def read_u32(self, addr: int) -> int:
        """从 DMEM 读取 32-bit 小端值。"""
        val = self.sim.state.dmem.load_u32(addr)
        return val if val is not None else 0

    def read_u256(self, addr: int) -> int:
        """从 DMEM 读取 256-bit 小端值。"""
        val = self.sim.state.dmem.load_u256(addr)
        return val if val is not None else 0

    def read_bytes(self, addr: int, length: int) -> bytes:
        """从 DMEM 读取任意字节。"""
        result = b''
        for i in range(0, length, 4):
            word = self.sim.state.dmem.load_u32(addr + i)
            if word is None:
                word = 0
            result += struct.pack('<I', word)
        return result[:length]

    def read_int_from_limbs(self, addr: int, nlimbs: int) -> int:
        """从 DMEM 读取 n 个 256-bit limb，组合成一个大整数。"""
        result = 0
        for i in range(nlimbs):
            val = self.sim.state.dmem.load_u256(addr + i * 32)
            if val is not None:
                result |= val << (256 * i)
        return result

    def run(self, verbose: bool = False) -> int:
        """
        运行固件直到 ECALL。

        返回: 执行指令数
        异常: RuntimeError（若 OTBN 报错）
        """
        self.sim.state.ext_regs.commit()
        self.sim.start(collect_stats=False)
        insn_count = self.sim.run(verbose=verbose, dump_file=None)

        err_bits = self.sim.state.ext_regs.read('ERR_BITS', False)
        if err_bits != 0:
            raise RuntimeError(
                f"OTBN execution error: ERR_BITS = {err_bits:#010x}")

        return insn_count


class TestCase:
    """单个测试用例。"""

    def __init__(self, name: str, inputs: dict, expected: dict):
        self.name = name
        self.inputs = inputs
        self.expected = expected
        self.actual = {}
        self.passed = False
        self.error_msg = ""

    def check(self, actual: dict) -> bool:
        self.actual = actual
        self.passed = True
        for key, exp_val in self.expected.items():
            act_val = actual.get(key)
            if act_val != exp_val:
                self.passed = False
                self.error_msg = (
                    f"  [{key}] expected={exp_val}\n"
                    f"  [{key}] actual  ={act_val}")
                return False
        return True


class TestRunner:
    """批量测试运行器，支持生成 Markdown 报告。"""

    def __init__(self, module_name: str):
        self.module_name = module_name
        self.cases: List[TestCase] = []
        self.passed = 0
        self.failed = 0
        self.start_time: Optional[datetime] = None
        self.end_time: Optional[datetime] = None

    def add(self, case: TestCase):
        self.cases.append(case)

    def report(self):
        total = len(self.cases)
        print(f"\n{'=' * 60}")
        print(f"Module: {self.module_name}")
        print(f"Total: {total}, Passed: {self.passed}, Failed: {self.failed}")
        print(f"{'=' * 60}")
        return self.failed == 0

    def run_all(self, sim: OtbnSimulator, exec_fn) -> bool:
        """
        执行所有测试用例。

        exec_fn: callable(sim, testcase) -> dict(actual_outputs)
        """
        self.start_time = datetime.now()
        for case in self.cases:
            try:
                actual = exec_fn(sim, case)
                if case.check(actual):
                    print(f"[PASS] {case.name}")
                    self.passed += 1
                else:
                    print(f"[FAIL] {case.name}\n{case.error_msg}")
                    self.failed += 1
            except Exception as e:
                print(f"[ERR ] {case.name}: {e}")
                case.passed = False
                case.error_msg = str(e)
                self.failed += 1
        self.end_time = datetime.now()

        return self.report()

    def _fmt_int_hex(self, v, bits_per_group: int = 256) -> str:
        """将大整数格式化为带分组的十六进制字符串。"""
        if v == 0:
            return "0x0"
        hex_str = f"{v:#x}"
        # 对于大整数，按每 bits_per_group bit 一组分组显示
        if v.bit_length() > 64:
            return f"{v:#x}  ({v.bit_length()} bit)"
        return hex_str

    def _fmt_val(self, v) -> str:
        """格式化单个值（支持 int、str 等）。"""
        if isinstance(v, int):
            return self._fmt_int_hex(v)
        return str(v)

    def generate_markdown_report(
        self,
        output_path: Optional[str] = None,
        test_method_desc: str = "",
        manual_test_guide: str = "",
        dmem_layout: str = "",
        show_all_io: bool = True,
    ) -> str:
        """
        生成 Markdown 格式的测试报告。

        参数:
            output_path:      报告输出文件路径（可选）
            test_method_desc: 测试方法说明文本（Markdown）
            manual_test_guide: 手动测试指南文本（Markdown）
            dmem_layout:      DMEM 布局说明文本（Markdown）
            show_all_io:      是否展示所有用例的输入输出对比（默认 True）

        返回报告文本；若指定 output_path 则同时写入文件。
        """
        total = len(self.cases)
        duration = ""
        if self.start_time and self.end_time:
            delta = self.end_time - self.start_time
            duration = f"{delta.total_seconds():.3f}s"

        lines = []
        lines.append(f"# Test Report: {self.module_name}")
        lines.append("")
        lines.append("## Summary")
        lines.append("")
        lines.append(f"- **Date**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        lines.append(f"- **Duration**: {duration}")
        lines.append(f"- **Total**: {total}")
        lines.append(f"- **Passed**: {self.passed}")
        lines.append(f"- **Failed**: {self.failed}")
        lines.append("")

        # 汇总状态
        if self.failed == 0:
            lines.append("## Result: PASS")
        else:
            lines.append("## Result: FAIL")
        lines.append("")

        # 测试方法说明
        if test_method_desc:
            lines.append("## Test Method")
            lines.append("")
            lines.append(test_method_desc)
            lines.append("")

        # DMEM 布局说明
        if dmem_layout:
            lines.append("## DMEM Layout")
            lines.append("")
            lines.append(dmem_layout)
            lines.append("")

        # 手动测试指南
        if manual_test_guide:
            lines.append("## Manual Test Guide")
            lines.append("")
            lines.append(manual_test_guide)
            lines.append("")

        # 详细结果表
        lines.append("## Test Results")
        lines.append("")
        lines.append("| # | Name | Status | Error |")
        lines.append("|---|------|--------|-------|")
        for i, case in enumerate(self.cases, 1):
            status = "PASS" if case.passed else "FAIL"
            error = case.error_msg.replace("\n", " ") if case.error_msg else ""
            lines.append(f"| {i} | {case.name} | {status} | {error} |")
        lines.append("")

        # 所有用例输入输出对比
        if show_all_io and self.cases:
            lines.append("## Input / Output Comparison")
            lines.append("")
            for case in self.cases:
                lines.append(f"### {case.name}")
                lines.append("")
                lines.append("**Inputs:**")
                lines.append("```")
                for k, v in case.inputs.items():
                    lines.append(f"  {k:12s} = {self._fmt_val(v)}")
                lines.append("```")
                lines.append("")
                lines.append("**Expected (Python reference):**")
                lines.append("```")
                for k, v in case.expected.items():
                    lines.append(f"  {k:12s} = {self._fmt_val(v)}")
                lines.append("```")
                lines.append("")
                lines.append("**Actual (OTBN firmware output):**")
                lines.append("```")
                if case.actual:
                    for k, v in case.actual.items():
                        lines.append(f"  {k:12s} = {self._fmt_val(v)}")
                else:
                    lines.append("  (no output - test raised exception)")
                lines.append("```")
                lines.append("")
                if case.error_msg:
                    lines.append(f"**Mismatch:** `{case.error_msg}`")
                    lines.append("")
                lines.append("")

        # 失败用例单独汇总（如果上面已经展示了全部，这里就只列错误汇总）
        failed_cases = [c for c in self.cases if not c.passed]
        if failed_cases:
            lines.append("## Failed Cases Summary")
            lines.append("")
            for case in failed_cases:
                lines.append(f"- **{case.name}**: {case.error_msg.replace(chr(10), ' ')}")
            lines.append("")

        report_text = "\n".join(lines)

        if output_path:
            os.makedirs(os.path.dirname(output_path) or ".", exist_ok=True)
            with open(output_path, "w", encoding="utf-8") as f:
                f.write(report_text)
            print(f"Report written to: {output_path}")

        return report_text
