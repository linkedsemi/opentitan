#!/usr/bin/env python3
"""
P-521 HAL simulation test (fast version).
Only tests a few key cases to verify Montgomery Ladder + OTBN atomic ops.
"""
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from test_framework import OtbnSimulator

ELF_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'start.elf')

P521_P = 2**521 - 1
P521_GX = 0x000000C6858E06B70404E9CD9E3ECB662395B4429C648139053FB521F828AF606B4D3DBAA14B5E77EFE75928FE1DC127A2FFA8DE3348B3C1856A429BF97E7E31C2E5BD66
P521_GY = 0x0000011839296a789a3bc0045c8a5fb42c7d1bd998f54449579b446817afbd17273e662c97ee72995ef42640c550b9013fad0761353c7086a272c24088be94769fd16650

ADDR_MODE = 0x00
ADDR_P    = 0x020
ADDR_Q    = 0x140
ADDR_R    = 0x260

MODE_POINT_DBL = 0x200
MODE_POINT_ADD = 0x201


def write_point(sim, addr, X, Y, Z):
    sim.write_int_as_limbs(addr, X, 3)
    sim.write_int_as_limbs(addr + 96, Y, 3)
    sim.write_int_as_limbs(addr + 192, Z, 3)

def read_point(sim, addr):
    X = sim.read_int_from_limbs(addr, 3)
    Y = sim.read_int_from_limbs(addr + 96, 3)
    Z = sim.read_int_from_limbs(addr + 192, 3)
    return (X, Y, Z)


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

def ref_inv(a):
    return pow(a, P521_P - 2, P521_P)


def jpoint_dbl(X1, Y1, Z1):
    if Z1 == 0:
        return (0, 1, 0)
    delta = ref_sqr(Z1)
    gamma = ref_sqr(Y1)
    beta = ref_mul(X1, gamma)
    t1 = (X1 - delta) % P521_P
    t2 = (X1 + delta) % P521_P
    t3 = ref_mul(t1, t2)
    alpha = (t3 * 3) % P521_P
    beta2 = (beta * 2) % P521_P
    beta4 = (beta2 * 2) % P521_P
    beta8 = (beta4 * 2) % P521_P
    X3 = (alpha * alpha - beta8) % P521_P
    t4 = (Y1 + Z1) % P521_P
    t5 = ref_sqr(t4)
    t6 = (t5 - gamma) % P521_P
    Z3 = (t6 - delta) % P521_P
    t7 = (beta4 - X3) % P521_P
    t8 = ref_mul(alpha, t7)
    g2 = ref_sqr(gamma)
    g2_8 = (g2 * 8) % P521_P
    Y3 = (t8 - g2_8) % P521_P
    return (X3, Y3, Z3)


def jpoint_add(X1, Y1, Z1, X2, Y2, Z2):
    Z2Z2 = ref_sqr(Z2)
    Z1Z1 = ref_sqr(Z1)
    U1 = ref_mul(X1, Z2Z2)
    U2 = ref_mul(X2, Z1Z1)
    S1 = ref_mul(Y1, ref_mul(Z2Z2, Z2))
    S2 = ref_mul(Y2, ref_mul(Z1Z1, Z1))
    H = (U2 - U1) % P521_P
    I = ref_sqr((H * 2) % P521_P)
    J = ref_mul(H, I)
    R = ((S2 - S1) * 2) % P521_P
    V = ref_mul(U1, I)
    X3 = (R * R - J - 2 * V) % P521_P
    Y3 = (R * (V - X3) - 2 * S1 * J) % P521_P
    Z3 = (2 * ref_mul(ref_mul(Z1, Z2), H)) % P521_P
    return (X3, Y3, Z3)


def jpoint_to_affine(X, Y, Z):
    if Z % P521_P == 0:
        return (0, 0)
    z_inv = ref_inv(Z)
    z_inv2 = ref_mul(z_inv, z_inv)
    z_inv3 = ref_mul(z_inv2, z_inv)
    x = ref_mul(X, z_inv2)
    y = ref_mul(Y, z_inv3)
    return (x, y)


class SimulatedHAL:
    def __init__(self, elf_path):
        self.sim = OtbnSimulator(elf_path)

    def point_dbl(self, X1, Y1, Z1):
        write_point(self.sim, ADDR_P, X1, Y1, Z1)
        self.sim.write_u32(ADDR_MODE, MODE_POINT_DBL)
        self.sim.run()
        return read_point(self.sim, ADDR_R)

    def point_add(self, X1, Y1, Z1, X2, Y2, Z2):
        write_point(self.sim, ADDR_P, X1, Y1, Z1)
        write_point(self.sim, ADDR_Q, X2, Y2, Z2)
        self.sim.write_u32(ADDR_MODE, MODE_POINT_ADD)
        self.sim.run()
        return read_point(self.sim, ADDR_R)

    def scalar_mult(self, k, Px, Py):
        r0 = (0, 1, 0)
        r1 = (Px % P521_P, Py % P521_P, 1)

        for i in range(520, -1, -1):
            bit = (k >> i) & 1
            if bit == 0:
                r0, r1 = r1, r0
            r0 = self.point_add(r0[0], r0[1], r0[2], r1[0], r1[1], r1[2])
            r1 = self.point_dbl(r1[0], r1[1], r1[2])
            if bit == 0:
                r0, r1 = r1, r0

        return jpoint_to_affine(r0[0], r0[1], r0[2])

    def base_mult(self, k):
        return self.scalar_mult(k, P521_GX, P521_GY)


passed = 0
failed = 0

def check(name, actual, expected):
    global passed, failed
    if actual == expected:
        print(f"  [PASS] {name}")
        passed += 1
    else:
        print(f"  [FAIL] {name}")
        print(f"    exp: 0x{expected:x}")
        print(f"    got: 0x{actual:x}")
        failed += 1


def main():
    print("P-521 HAL Simulation Test (fast)")
    print("Each scalar mult = 1042 OTBN calls, be patient...")

    hal = SimulatedHAL(ELF_PATH)

    print("\n--- BaseMult: 1*G = G ---")
    rx, ry = hal.base_mult(1)
    ex, ey = jpoint_to_affine(P521_GX, P521_GY, 1)
    check("1G_x", rx, ex)
    check("1G_y", ry, ey)

    print("\n--- BaseMult: 2*G ---")
    rx, ry = hal.base_mult(2)
    g2 = jpoint_dbl(P521_GX, P521_GY, 1)
    ex, ey = jpoint_to_affine(g2[0], g2[1], g2[2])
    check("2G_x", rx, ex)
    check("2G_y", ry, ey)

    print("\n--- BaseMult: 3*G ---")
    rx, ry = hal.base_mult(3)
    g3 = jpoint_add(P521_GX, P521_GY, 1, g2[0], g2[1], g2[2])
    ex, ey = jpoint_to_affine(g3[0], g3[1], g3[2])
    check("3G_x", rx, ex)
    check("3G_y", ry, ey)

    print("\n--- ScalarMult: 2 * 3G = 6G ---")
    rx, ry = hal.scalar_mult(2, g3[0], g3[1])
    g6 = jpoint_dbl(g3[0], g3[1], g3[2])
    ex, ey = jpoint_to_affine(g6[0], g6[1], g6[2])
    check("6G_x", rx, ex)
    check("6G_y", ry, ey)

    print(f"\nResults: {passed} passed, {failed} failed")
    return 1 if failed > 0 else 0


if __name__ == '__main__':
    sys.exit(main())
