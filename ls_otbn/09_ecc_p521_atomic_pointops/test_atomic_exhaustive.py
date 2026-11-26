#!/usr/bin/env python3
"""Exhaustive random test for P-521 atomic operations."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'start.elf')
P521_P = 2**521 - 1
P521_GX = 0x000000C6858E06B70404E9CD9E3ECB662395B4429C648139053FB521F828AF606B4D3DBAA14B5E77EFE75928FE1DC127A2FFA8DE3348B3C1856A429BF97E7E31C2E5BD66
P521_GY = 0x0000011839296a789a3bc0045c8a5fb42c7d1bd998f54449579b446817afbd17273e662c97ee72995ef42640c550b9013fad0761353c7086a272c24088be94769fd16650

ADDR_MODE, ADDR_P, ADDR_Q, ADDR_R = 0x00, 0x020, 0x140, 0x260
MODE_ADD, MODE_SUB, MODE_MUL = 0x100, 0x101, 0x102
MODE_DBL, MODE_ADD_PT = 0x200, 0x201

def write_c(sim, addr, v): sim.write_int_as_limbs(addr, v, 3)
def read_c(sim, addr): return sim.read_int_from_limbs(addr, 3)
def write_pt(sim, addr, X, Y, Z):
    write_c(sim, addr, X); write_c(sim, addr+96, Y); write_c(sim, addr+192, Z)
def read_pt(sim, addr):
    return (read_c(sim, addr), read_c(sim, addr+96), read_c(sim, addr+192))

def ref_add(a, b): return (a + b) % P521_P
def ref_sub(a, b): return (a - b) % P521_P
def ref_mul(a, b):
    c = a * b; c_low = c & ((1 << 521) - 1); c_high = c >> 521
    r = c_low + c_high
    return r - P521_P if r >= P521_P else r

def ref_sqr(a): return ref_mul(a, a)

def jdbl(X, Y, Z):
    if Z == 0: return (0, 1, 0)
    d = ref_sqr(Z); g = ref_sqr(Y); b = ref_mul(X, g)
    t1 = (X - d) % P521_P; t2 = (X + d) % P521_P; t3 = ref_mul(t1, t2)
    a = (t3 * 3) % P521_P; b2 = (b * 2) % P521_P; b4 = (b2 * 2) % P521_P; b8 = (b4 * 2) % P521_P
    X3 = (a * a - b8) % P521_P
    t4 = (Y + Z) % P521_P; t5 = ref_sqr(t4); t6 = (t5 - g) % P521_P; Z3 = (t6 - d) % P521_P
    t7 = (b4 - X3) % P521_P; t8 = ref_mul(a, t7); g2 = ref_sqr(g); g8 = (g2 * 8) % P521_P
    Y3 = (t8 - g8) % P521_P
    return (X3, Y3, Z3)

def jadd(X1, Y1, Z1, X2, Y2, Z2):
    z2z2 = ref_sqr(Z2); z1z1 = ref_sqr(Z1)
    u1 = ref_mul(X1, z2z2); u2 = ref_mul(X2, z1z1)
    s1 = ref_mul(Y1, ref_mul(z2z2, Z2)); s2 = ref_mul(Y2, ref_mul(z1z1, Z1))
    h = (u2 - u1) % P521_P; i = ref_sqr((h * 2) % P521_P); j = ref_mul(h, i)
    r = ((s2 - s1) * 2) % P521_P; v = ref_mul(u1, i)
    X3 = (r * r - j - 2 * v) % P521_P
    Y3 = (r * (v - X3) - 2 * s1 * j) % P521_P
    Z3 = (2 * ref_mul(ref_mul(Z1, Z2), h)) % P521_P
    return (X3, Y3, Z3)

passed = failed = 0
def check(name, act, exp):
    global passed, failed
    if act == exp: passed += 1
    else:
        failed += 1
        if failed <= 3:
            print(f"  [FAIL] {name}: exp=0x{exp:x} got=0x{act:x}")

sim = OtbnSimulator(ELF_PATH)
random.seed(12345)

print("=== FIELD_ADD x200 ===")
for i in range(200):
    a = random.randrange(P521_P); b = random.randrange(P521_P)
    write_c(sim, ADDR_P, a); write_c(sim, ADDR_Q, b)
    sim.write_u32(ADDR_MODE, MODE_ADD); sim.run()
    check(f"add_{i}", read_c(sim, ADDR_R), ref_add(a, b))
print(f"  {passed} passed, {failed} failed")

print("=== FIELD_SUB x200 ===")
p0, f0 = passed, failed
for i in range(200):
    a = random.randrange(P521_P); b = random.randrange(P521_P)
    write_c(sim, ADDR_P, a); write_c(sim, ADDR_Q, b)
    sim.write_u32(ADDR_MODE, MODE_SUB); sim.run()
    check(f"sub_{i}", read_c(sim, ADDR_R), ref_sub(a, b))
print(f"  {passed-p0} passed, {failed-f0} failed")

print("=== FIELD_MUL x200 ===")
p0, f0 = passed, failed
for i in range(200):
    a = random.randrange(P521_P); b = random.randrange(P521_P)
    write_c(sim, ADDR_P, a); write_c(sim, ADDR_Q, b)
    sim.write_u32(ADDR_MODE, MODE_MUL); sim.run()
    check(f"mul_{i}", read_c(sim, ADDR_R), ref_mul(a, b))
print(f"  {passed-p0} passed, {failed-f0} failed")

print("=== POINT_DBL x100 ===")
p0, f0 = passed, failed
pts = [(P521_GX, P521_GY, 1)]
for i in range(99):
    X, Y, Z = pts[-1]
    pts.append(jdbl(X, Y, Z))
for i, (X, Y, Z) in enumerate(pts):
    write_pt(sim, ADDR_P, X, Y, Z)
    sim.write_u32(ADDR_MODE, MODE_DBL); sim.run()
    rx, ry, rz = read_pt(sim, ADDR_R)
    ex, ey, ez = pts[(i + 1) % len(pts)] if i + 1 < len(pts) else jdbl(X, Y, Z)
    check(f"dbl_{i}_x", rx, ex); check(f"dbl_{i}_y", ry, ey); check(f"dbl_{i}_z", rz, ez)
print(f"  {passed-p0} passed, {failed-f0} failed")

print("=== POINT_ADD x100 ===")
p0, f0 = passed, failed
for i in range(100):
    # Use G + 2^i * G for variety
    idx1 = i % len(pts); idx2 = (i * 3 + 1) % len(pts)
    x1, y1, z1 = pts[idx1]; x2, y2, z2 = pts[idx2]
    write_pt(sim, ADDR_P, x1, y1, z1); write_pt(sim, ADDR_Q, x2, y2, z2)
    sim.write_u32(ADDR_MODE, MODE_ADD_PT); sim.run()
    rx, ry, rz = read_pt(sim, ADDR_R)
    ex, ey, ez = jadd(x1, y1, z1, x2, y2, z2)
    check(f"add_{i}_x", rx, ex); check(f"add_{i}_y", ry, ey); check(f"add_{i}_z", rz, ez)
print(f"  {passed-p0} passed, {failed-f0} failed")

print(f"\n========================================")
print(f"TOTAL: {passed} passed, {failed} failed")
print(f"========================================")
