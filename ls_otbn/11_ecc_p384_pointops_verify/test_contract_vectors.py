#!/usr/bin/env python3
"""
Run the interface-contract test vectors for the generic double-scalar mode.

Vectors: .claude/tpm_work/2026-11-25-p384-verify-timing-analysis/
         OTBN-双标量乘-测试向量-2026-11-25.json

Inputs/outputs in the contract are big-endian hex (curve width). The firmware
DMEM is little-endian and uses 64-byte cells, so values are converted here.

Usage:
    python3 test_contract_vectors.py --curve p384
"""
import os
import sys
import json
import argparse
from elftools.elf.elffile import ELFFile

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, ".."))
from test_framework import OtbnSimulator  # noqa: E402

ELF = os.path.join(_HERE, "p384_pointops.elf")
DEFAULT_JSON = ("/home/sdarling/opentitan/.claude/tpm_work/"
                "2026-11-25-p384-verify-timing-analysis/"
                "OTBN-双标量乘-测试向量-2026-11-25.json")
MODE_DOUBLE_SCALAR = 3


def load_symbols(path):
    out = {}
    with open(path, "rb") as f:
        elf = ELFFile(f)
        sec = elf.get_section_by_name(".symtab")
        for s in sec.iter_symbols():
            if s.name:
                out[s.name] = s["st_value"]
    return out


SYMS = load_symbols(ELF)


def write_cell(sim, name, val):
    a = SYMS[name]
    sim.write_u256(a, val & ((1 << 256) - 1))
    sim.write_u256(a + 32, (val >> 256) & ((1 << 256) - 1))


def read_cell(sim, name):
    a = SYMS[name]
    return sim.read_u256(a) | (sim.read_u256(a + 32) << 256)


def h(s):
    return int(s, 16)


def run_case(case):
    sim = OtbnSimulator(ELF)
    sim.write_u32(SYMS["mode"], MODE_DOUBLE_SCALAR)
    write_cell(sim, "scalar_d", h(case["a"]))
    write_cell(sim, "scalar_u", h(case["b"]))
    write_cell(sim, "px", h(case["px"]))
    write_cell(sim, "py", h(case["py"]))
    write_cell(sim, "qx", h(case["qx"]))
    write_cell(sim, "qy", h(case["qy"]))
    insn = sim.run()
    rx = read_cell(sim, "rx")
    ry = read_cell(sim, "ry")
    ok = sim.read_u32(SYMS["ok"])
    fw_id = sim.read_u32(SYMS["fw_version"])
    return rx, ry, ok, fw_id, insn


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--curve", default="p384")
    ap.add_argument("--json", default=DEFAULT_JSON)
    args = ap.parse_args()

    with open(args.json, "r", encoding="utf-8") as f:
        data = json.load(f)
    curves = {c["curve"]: c for c in data}
    if args.curve not in curves:
        print(f"curve {args.curve} not in {list(curves)}")
        return 2
    curve = curves[args.curve]

    print(f"ELF: {ELF}")
    print(f"IMEM end = 0x{SYMS['_imem_end']:x} ({SYMS['_imem_end']} B), "
          f"DMEM end = 0x{SYMS['_dmem_bss_end']:x} ({SYMS['_dmem_bss_end']} B)")
    print(f"curve={args.curve} (n={curve['n']})")
    print("-" * 70)

    passed = 0
    for i, case in enumerate(curve["cases"], 1):
        exp_x, exp_y = h(case["rx"]), h(case["ry"])
        try:
            rx, ry, ok, fw_id, insn = run_case(case)
        except Exception as e:  # ERR_BITS != 0 -> RuntimeError
            print(f"[FAIL] #{i} {case['label']:28s} exception: {e}")
            continue
        good = (rx == exp_x) and (ry == exp_y) and (ok == 1)
        passed += good
        tag = "PASS" if good else "FAIL"
        inf = " (inf)" if case.get("inf") else ""
        print(f"[{tag}] #{i} {case['label']:28s}{inf}  fw_id={fw_id:#010x} ok={ok} insn={insn:,}")
        if not good:
            print(f"       exp=({exp_x:#x}, {exp_y:#x})")
            print(f"       got=({rx:#x}, {ry:#x})")

    print("-" * 70)
    print(f"Total: {len(curve['cases'])}, Passed: {passed}, Failed: {len(curve['cases']) - passed}")
    return 0 if passed == len(curve["cases"]) else 1


if __name__ == "__main__":
    sys.exit(main())
