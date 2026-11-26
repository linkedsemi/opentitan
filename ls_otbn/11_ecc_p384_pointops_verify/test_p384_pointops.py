#!/usr/bin/env python3
"""
P-384 point ops + generic double scalar multiplication firmware test.

Modes:
  1 EccScalarMult   R = d*S          (constant time)
  2 EccPointAdd     R = S+Q
  3 EccDoubleScalar R = a*P + b*Q    (generic Shamir, variable time)
  4 EccCurveInit
  5 EccBaseMult     R = d*G          (constant time)

ECDSA verification is exercised end-to-end: the host computes
u1 = z*s^-1, u2 = r*s^-1 (mod n), calls mode 3 with P=G, Q=public key,
and checks R.x mod n == r.

Run:
    python3 test_p384_pointops.py          # fast suite
    python3 test_p384_pointops.py --full   # + scalar_mult golden regression
"""
import os
import sys
import hashlib
import secrets
from elftools.elf.elffile import ELFFile

_HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(_HERE, ".."))
from test_framework import OtbnSimulator  # noqa: E402

ELF = os.path.join(_HERE, "p384_pointops.elf")

P = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFF
N = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7634D81F4372DDF581A0DB248B0A77AECEC196ACCC52973
GX = 0xAA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7
GY = 0x3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F
G = (GX, GY)

MODE_SCALAR_MULT, MODE_POINT_ADD, MODE_DOUBLE_SCALAR = 1, 2, 3
MODE_CURVE_INIT, MODE_BASE_MULT = 4, 5

# Golden vectors validated against the `ecdsa` library in
# ls_otbn/08_ecc_p384_pointops/report.md.
GOLDEN_POINT_ADD_G_G = (
    0x8d999057ba3d2d969260045c55b97f089025959a6f434d651d207d19fb96e9e4fe0e86ebe0e64f85b96a9c75295df61,
    0x8e80f1fa5b1b3cedb7bfe8dffd6dba74b275d875bc6cc43e904e505f256ab4255ffd43e94d39e22d61501e700a940e80,
)
GOLDEN_BASE_MULT = (
    0x29930279d97a9ef815cc8f30644995044cbe3c7ca77e91f14052ff1a1b11caac7e096f0adec024c63cbb651dfd993839,
    0xffa490d261011587b01eaee2e3eb37dd8c64a07bc53b7de359863d66bd7d356fe954e58dc3280715664fe06b067c99c0,
    0x93a6460522bb9b32a2f7502ce3bc3a055c4e35f412316ecfe7ada1af9ae6681787adfaa6151a6c472ea801b6072b5516,
)
# d*G + u*G (P = Q = G) — equal to the old two-ladder double_scalar vector.
GOLDEN_DOUBLE_SCALAR = (
    0xa63d5977ba4e7929325bb9a69c7c8d30bf2dd749477ca0292f0b9c398e8787b414a0a8a2b68ccd6ca3bbd3f2eed68751,
    0xb36c3e44bb642aca0bba7c72500351336ca2c90459bfe57aad732e13f5ca067c20836b3260932055f01fa5f9bb2081db,
    0x3f06c20c72a3a21eb42ccce0e2c7d37c6dbf57a5e2db5828af7f6ef2d8c0b02ccda5e3faf342a932a7bb51a8a4714dfb,
    0xa1b3fb12a74213360ca8918e169957dbcefc9bf93107f3ddb1741887d57df1552f64687f1dc9a84b5b3be8aeb2318924,
)
GOLDEN_SCALAR_MULT = (
    0x5ba9a8c9f325f911f0ac6c2bbf73e13df6e95480ef7f1ab0ab916b81ddd8bb1f7bb46ecb4b30b7b87c5bb7af40b17b61,
    0xbdfc335506d69976ab3531be2412fc34f675be7d0f774d02aacfdf5e0a10020976431910dd389ee021d67b813ca7366,
    0x56a292e83776427a8213bf15e43e51f8d717f0f23ea001cdc7c561c990ee9f1e0cb94221d7d4742c8416e6c2e37414de,
    0xc3371b42a8ff79e38fc3a95645f89af92eb3a14c0eda51e1a39352fcc1ec789142e7d84f4edd12f9ae361987951745f9,
    0xaa4220db36b65357eed95285af566d4c97c8344da37f304f426e3dd2d6d23c635da29c219b4787dd88a09523c37594e0,
)


# ----------------------------- fast Jacobian EC -----------------------------
def _j_double(Pt):
    X, Y, Z = Pt
    if Y == 0:
        return (0, 1, 0)
    YY = Y * Y % P
    S = 4 * X * YY % P
    Z2 = Z * Z % P
    M = (3 * X * X - 3 * Z2 * Z2) % P      # a = -3
    X3 = (M * M - 2 * S) % P
    Y3 = (M * (S - X3) - 8 * YY * YY) % P
    return (X3, Y3, 2 * Y * Z % P)


def _j_add(Pt, Qt):
    if Pt[2] == 0:
        return Qt
    if Qt[2] == 0:
        return Pt
    X1, Y1, Z1 = Pt
    X2, Y2, Z2 = Qt
    Z1Z1 = Z1 * Z1 % P
    Z2Z2 = Z2 * Z2 % P
    U1 = X1 * Z2Z2 % P
    U2 = X2 * Z1Z1 % P
    S1 = Y1 * Z2 * Z2Z2 % P
    S2 = Y2 * Z1 * Z1Z1 % P
    if U1 == U2:
        if S1 != S2:
            return (0, 1, 0)
        return _j_double(Pt)
    H = (U2 - U1) % P
    R = (S2 - S1) % P
    HH = H * H % P
    HHH = H * HH % P
    V = U1 * HH % P
    X3 = (R * R - HHH - 2 * V) % P
    Y3 = (R * (V - X3) - S1 * HHH) % P
    return (X3, Y3, H * Z1 * Z2 % P)


def _j_to_affine(Pt):
    if Pt[2] == 0:
        return None
    zi = pow(Pt[2], P - 2, P)
    zi2 = zi * zi % P
    return (Pt[0] * zi2 % P, Pt[1] * zi2 * zi % P)


def ec_mul(k, point):
    if k == 0:
        return None
    base = (point[0], point[1], 1)
    acc = (0, 1, 0)
    while k:
        if k & 1:
            acc = _j_add(acc, base)
        base = _j_double(base)
        k >>= 1
    return _j_to_affine(acc)


def ec_add_affine(p1, p2):
    if p1 is None:
        return p2
    if p2 is None:
        return p1
    return _j_to_affine(_j_add((p1[0], p1[1], 1), (p2[0], p2[1], 1)))


# ----------------------------- ELF helpers -----------------------------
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
    addr = SYMS[name]
    sim.write_u256(addr, val & ((1 << 256) - 1))
    sim.write_u256(addr + 32, (val >> 256) & ((1 << 256) - 1))


def read_cell(sim, name):
    a = SYMS[name]
    return sim.read_u256(a) | (sim.read_u256(a + 32) << 256)


def run_mode(mode, writes):
    sim = OtbnSimulator(ELF)
    sim.write_u32(SYMS["mode"], mode)
    for name, val in writes:
        if name in ("curve_id", "ok"):
            sim.write_u32(SYMS[name], val)
        else:
            write_cell(sim, name, val)
    insn = sim.run()
    return sim, insn


# ----------------------------- tests -----------------------------
results = []


def check(name, cond, detail=""):
    results.append((name, cond, detail))
    print(f"[{'PASS' if cond else 'FAIL'}] {name}" + (f"  {detail}" if detail and not cond else ""))


def test_curve_init():
    sim, _ = run_mode(MODE_CURVE_INIT, [("curve_id", 0x200)])
    check("curve_init valid", sim.read_u32(SYMS["ok"]) == 1)


def test_point_add():
    sim, _ = run_mode(MODE_POINT_ADD, [("px", GX), ("py", GY), ("qx", GX), ("qy", GY)])
    check("point_add G+G", (read_cell(sim, "rx"), read_cell(sim, "ry")) == GOLDEN_POINT_ADD_G_G)


def test_base_mult():
    d, ex, ey = GOLDEN_BASE_MULT
    sim, _ = run_mode(MODE_BASE_MULT, [("scalar_d", d)])
    check("base_mult d*G (golden)", (read_cell(sim, "rx"), read_cell(sim, "ry")) == (ex, ey))


def test_scalar_mult_golden():
    d, sx, sy, ex, ey = GOLDEN_SCALAR_MULT
    sim, _ = run_mode(MODE_SCALAR_MULT, [("scalar_d", d), ("px", sx), ("py", sy)])
    check("scalar_mult k*S (golden)", (read_cell(sim, "rx"), read_cell(sim, "ry")) == (ex, ey))


def _ds(a, b, Ppt, Qpt):
    sim, insn = run_mode(MODE_DOUBLE_SCALAR,
                         [("scalar_d", a), ("scalar_u", b),
                          ("px", Ppt[0]), ("py", Ppt[1]),
                          ("qx", Qpt[0]), ("qy", Qpt[1])])
    return (read_cell(sim, "rx"), read_cell(sim, "ry")), insn


def test_double_scalar_golden():
    a, b, ex, ey = GOLDEN_DOUBLE_SCALAR
    got, insn = _ds(a, b, G, G)
    check("double_scalar a*G+b*G (golden)", got == (ex, ey),
          f"got={got[0]:#x},{got[1]:#x}")
    print(f"      EccDoubleScalar insn = {insn:,}")


def test_double_scalar_generic():
    a = secrets.randbelow(N - 1) + 1
    b = secrets.randbelow(N - 1) + 1
    Pp = ec_mul(secrets.randbelow(N - 1) + 1, G)
    Qp = ec_mul(secrets.randbelow(N - 1) + 1, G)
    exp = ec_add_affine(ec_mul(a, Pp), ec_mul(b, Qp))
    got, _ = _ds(a, b, Pp, Qp)
    check("double_scalar generic a*P+b*Q", got == exp)


def _sign(d, z, k):
    R = ec_mul(k, G)
    r = R[0] % N
    s = pow(k, -1, N) * (z + r * d) % N
    return r, s


def test_ecdsa_verify_via_host():
    """ECDSA verify = host computes u1,u2; firmware does u1*G + u2*Q."""
    d = secrets.randbelow(N - 1) + 1
    Qp = ec_mul(d, G)
    for i in range(2):
        z = int.from_bytes(hashlib.sha384(f"p384-msg-{i}".encode()).digest(), "big") % N
        k = secrets.randbelow(N - 1) + 1
        r, s = _sign(d, z, k)
        if r == 0 or s == 0:
            continue
        sinv = pow(s, -1, N)
        u1 = z * sinv % N
        u2 = r * sinv % N
        (Rx, _Ry), _ = _ds(u1, u2, G, Qp)
        check(f"ECDSA verify (host u1/u2) #{i}: R.x mod n == r", Rx % N == r,
              f"Rxmodn={Rx % N:#x} r={r:#x}")


def main():
    print(f"ELF: {ELF}")
    print(f"IMEM end = 0x{SYMS['_imem_end']:x} ({SYMS['_imem_end']} B), "
          f"DMEM end = 0x{SYMS['_dmem_bss_end']:x} ({SYMS['_dmem_bss_end']} B)")
    print("-" * 60)
    test_curve_init()
    test_point_add()
    test_base_mult()
    if "--full" in sys.argv:
        test_scalar_mult_golden()
    test_double_scalar_golden()
    test_double_scalar_generic()
    test_ecdsa_verify_via_host()
    print("-" * 60)
    passed = sum(1 for _, c, _ in results if c)
    print(f"Total: {len(results)}, Passed: {passed}, Failed: {len(results) - passed}")
    return 0 if passed == len(results) else 1


if __name__ == "__main__":
    sys.exit(main())
