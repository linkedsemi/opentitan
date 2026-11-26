#!/usr/bin/env python3
"""Verify loopi+jal passes on Python ISS (but would fail on real hardware)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator

ELF = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'test_loop/start.elf')

sim = OtbnSimulator(ELF)
sim.write_u32(0x00, 0x100)  # MODE_TEST_LOOP_JAL
sim.run()
result = sim.read_u32(0x04)
print(f"result = {result}")
assert result == 3, f"Expected 3, got {result}"
print("[PASS] loopi+jal works on Python ISS")
