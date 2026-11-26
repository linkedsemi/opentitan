#!/usr/bin/env python3
"""
P-521 ECC atomic operations test.
Tests each OTBN atomic mode against Python int reference.
"""
import sys
import os
import random

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'start.elf')

P521_P = 2**521 - 1
P521_GX = 0x000000C6858E06B70404E9CD9E3ECB662395B4429C648139053FB521F828AF606B4D3DBAA14B5E77EFE75928FE1DC127A2FFA8DE3348B3C1856A429BF97E7E31C2E5BD66
P521_GY = 0x0000011839296a789a3bc0045c8a5fb42c7d1bd998f54449579b446817afbd17273e662c97ee72995ef42640c550b9013fad0761353c7086a272c24088be94769fd16650

# DMEM layout (must match main.s)
ADDR_MODE = 0x00
ADDR_P    = 0x020
ADDR_Q    = 0x140
ADDR_R    = 0x260

MODE_FIELD_ADD = 0x100
MODE_FIELD_SUB = 0x101
MODE_FIELD_MUL = 0x102
MODE_POINT_DBL = 0x200
MODE_POINT_ADD = 0x201


def write_coord(sim, addr, val):
    """Write a P-521 field element (up to 521 bits) as 3 WDR limbs."""
    sim.write_int_as_limbs(addr, val, 3)


def read_coord(sim, addr):
    """Read a P-521 field element from 3 WDR limbs."""
    return sim.read_int_from_limbs(addr, 3)


def write_point(sim, addr, X, Y, Z):
    """Write a Jacobian point."""
    write_coord(sim, addr, X)
    write_coord(sim, addr + 96, Y)
    write_coord(sim, addr + 192, Z)


def read_point(sim, addr):
    """Read a Jacobian point."""
    X = read_coord(sim, addr)
    Y = read_coord(sim, addr + 96)
    Z = read_coord(sim, addr + 192)
    return (X, Y, Z)


def run_mode(sim, mode):
    """Set mode and run OTBN."""
    sim.write_u32(ADDR_MODE, mode)
    sim.run()


# -----------------------------------------------------------------------------
# Field operation reference implementations
# -----------------------------------------------------------------------------

def ref_add(a, b):
    return (a + b) % P521_P


def ref_sub(a, b):
    return (a - b) % P521_P


def ref_mul(a, b):
    c = a * b
    c_low = c & ((1 << 521) - 1)
    c_high = c >> 521
    r = c_low + c_high
    if r >= P521_P:
        r -= P521_P
    return r


def ref_sqr(a):
    return ref_mul(a, a)


# -----------------------------------------------------------------------------
# Point operation reference implementations (Jacobian)
# -----------------------------------------------------------------------------

def jpoint_dbl(X1, Y1, Z1):
    """Jacobian point doubling."""
    if Z1 == 0:
        return (0, 1, 0)
    delta = ref_sqr(Z1)
    gamma = ref_sqr(Y1)
    beta = ref_mul(X1, gamma)
    t1 = ref_sub(X1, delta)
    t2 = ref_add(X1, delta)
    t3 = ref_mul(t1, t2)
    alpha = ref_add(t3, ref_add(t3, t3))
    beta2 = ref_add(beta, beta)
    beta4 = ref_add(beta2, beta2)
    beta8 = ref_add(beta4, beta4)
    X3 = ref_sub(ref_sqr(alpha), beta8)
    t4 = ref_add(Y1, Z1)
    t5 = ref_sqr(t4)
    t6 = ref_sub(t5, gamma)
    Z3 = ref_sub(t6, delta)
    t7 = ref_sub(beta4, X3)
    t8 = ref_mul(alpha, t7)
    g2 = ref_sqr(gamma)
    g2_2 = ref_add(g2, g2)
    g2_4 = ref_add(g2_2, g2_2)
    g2_8 = ref_add(g2_4, g2_4)
    Y3 = ref_sub(t8, g2_8)
    return (X3, Y3, Z3)


def jpoint_add(X1, Y1, Z1, X2, Y2, Z2):
    """Jacobian point addition (assumes P != Q, neither is identity)."""
    Z2Z2 = ref_sqr(Z2)
    Z1Z1 = ref_sqr(Z1)
    U1 = ref_mul(X1, Z2Z2)
    U2 = ref_mul(X2, Z1Z1)
    S1 = ref_mul(Y1, ref_mul(Z2Z2, Z2))
    S2 = ref_mul(Y2, ref_mul(Z1Z1, Z1))
    H = ref_sub(U2, U1)
    I = ref_sqr(ref_add(H, H))
    J = ref_mul(H, I)
    R = ref_add(ref_sub(S2, S1), ref_sub(S2, S1))
    V = ref_mul(U1, I)
    X3 = ref_sub(ref_sub(ref_sqr(R), J), ref_add(V, V))
    Y3 = ref_sub(ref_mul(R, ref_sub(V, X3)), ref_mul(ref_add(S1, S1), J))
    Z1Z2 = ref_mul(Z1, Z2)
    Z3 = ref_mul(ref_add(Z1Z2, Z1Z2), H)
    return (X3, Y3, Z3)


# -----------------------------------------------------------------------------
# Test runners
# -----------------------------------------------------------------------------

passed = 0
failed = 0


def check(name, actual, expected):
    global passed, failed
    if actual == expected:
        print(f"  [PASS] {name}")
        passed += 1
    else:
        print(f"  [FAIL] {name}")
        print(f"    expected: 0x{expected:x}")
        print(f"    actual:   0x{actual:x}")
        failed += 1


def test_field_add(sim):
    print("\n=== FIELD_ADD ===")
    # Test 1: simple addition
    a, b = 12345, 67890
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_ADD)
    r = read_coord(sim, ADDR_R)
    check("simple", r, ref_add(a, b))

    # Test 2: near boundary
    a = P521_P - 1
    b = 1
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_ADD)
    r = read_coord(sim, ADDR_R)
    check("boundary_p", r, ref_add(a, b))

    # Test 3: random
    for i in range(20):
        a = random.randrange(P521_P)
        b = random.randrange(P521_P)
        write_coord(sim, ADDR_P, a)
        write_coord(sim, ADDR_Q, b)
        run_mode(sim, MODE_FIELD_ADD)
        r = read_coord(sim, ADDR_R)
        check(f"random_{i}", r, ref_add(a, b))


def test_field_sub(sim):
    print("\n=== FIELD_SUB ===")
    # Test 1: simple subtraction
    a, b = 67890, 12345
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_SUB)
    r = read_coord(sim, ADDR_R)
    check("simple", r, ref_sub(a, b))

    # Test 2: borrow
    a = 1
    b = 2
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_SUB)
    r = read_coord(sim, ADDR_R)
    check("borrow", r, ref_sub(a, b))

    # Test 3: random
    for i in range(20):
        a = random.randrange(P521_P)
        b = random.randrange(P521_P)
        write_coord(sim, ADDR_P, a)
        write_coord(sim, ADDR_Q, b)
        run_mode(sim, MODE_FIELD_SUB)
        r = read_coord(sim, ADDR_R)
        check(f"random_{i}", r, ref_sub(a, b))


def test_field_mul(sim):
    print("\n=== FIELD_MUL ===")
    # Test 1: simple
    a, b = 12345, 67890
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_MUL)
    r = read_coord(sim, ADDR_R)
    check("simple", r, ref_mul(a, b))

    # Test 2: near boundary
    a = P521_P - 1
    b = P521_P - 1
    write_coord(sim, ADDR_P, a)
    write_coord(sim, ADDR_Q, b)
    run_mode(sim, MODE_FIELD_MUL)
    r = read_coord(sim, ADDR_R)
    check("boundary", r, ref_mul(a, b))

    # Test 3: random
    for i in range(20):
        a = random.randrange(P521_P)
        b = random.randrange(P521_P)
        write_coord(sim, ADDR_P, a)
        write_coord(sim, ADDR_Q, b)
        run_mode(sim, MODE_FIELD_MUL)
        r = read_coord(sim, ADDR_R)
        check(f"random_{i}", r, ref_mul(a, b))


def test_point_dbl(sim):
    print("\n=== POINT_DBL ===")
    # Test 1: double G (Z=1)
    write_point(sim, ADDR_P, P521_GX, P521_GY, 1)
    run_mode(sim, MODE_POINT_DBL)
    rx, ry, rz = read_point(sim, ADDR_R)
    ex, ey, ez = jpoint_dbl(P521_GX, P521_GY, 1)
    check("G_dbl_X", rx, ex)
    check("G_dbl_Y", ry, ey)
    check("G_dbl_Z", rz, ez)

    # Test 2: double a random point (affine Z=1)
    # Use 2G as test point
    write_point(sim, ADDR_P, ex, ey, ez)
    run_mode(sim, MODE_POINT_DBL)
    rx2, ry2, rz2 = read_point(sim, ADDR_R)
    ex2, ey2, ez2 = jpoint_dbl(ex, ey, ez)
    check("2G_dbl_X", rx2, ex2)
    check("2G_dbl_Y", ry2, ey2)
    check("2G_dbl_Z", rz2, ez2)


def test_point_add(sim):
    print("\n=== POINT_ADD ===")
    # Test 1: G + 2G = 3G
    # First compute 2G
    g2 = jpoint_dbl(P521_GX, P521_GY, 1)
    # Then G + 2G
    write_point(sim, ADDR_P, P521_GX, P521_GY, 1)
    write_point(sim, ADDR_Q, g2[0], g2[1], g2[2])
    run_mode(sim, MODE_POINT_ADD)
    rx, ry, rz = read_point(sim, ADDR_R)
    ex, ey, ez = jpoint_add(P521_GX, P521_GY, 1, g2[0], g2[1], g2[2])
    check("G_plus_2G_X", rx, ex)
    check("G_plus_2G_Y", ry, ey)
    check("G_plus_2G_Z", rz, ez)

    # Test 2: 2G + 3G = 5G
    g3 = jpoint_add(P521_GX, P521_GY, 1, g2[0], g2[1], g2[2])
    write_point(sim, ADDR_P, g2[0], g2[1], g2[2])
    write_point(sim, ADDR_Q, g3[0], g3[1], g3[2])
    run_mode(sim, MODE_POINT_ADD)
    rx, ry, rz = read_point(sim, ADDR_R)
    ex, ey, ez = jpoint_add(g2[0], g2[1], g2[2], g3[0], g3[1], g3[2])
    check("2G_plus_3G_X", rx, ex)
    check("2G_plus_3G_Y", ry, ey)
    check("2G_plus_3G_Z", rz, ez)


# -----------------------------------------------------------------------------
# main
# -----------------------------------------------------------------------------

def main():
    global passed, failed
    random.seed(42)

    print("========================================")
    print("P-521 Atomic Operations Test")
    print("========================================")

    sim = OtbnSimulator(ELF_PATH)

    test_field_add(sim)
    test_field_sub(sim)
    test_field_mul(sim)
    test_point_dbl(sim)
    test_point_add(sim)

    print("\n========================================")
    print(f"Results: {passed} passed, {failed} failed")
    print("========================================")

    return 1 if failed > 0 else 0


if __name__ == '__main__':
    sys.exit(main())
