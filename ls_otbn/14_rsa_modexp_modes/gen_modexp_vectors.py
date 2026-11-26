"""Generate the fixed modexp test vectors used by OTBN_FW_HANDOFF.md.

Deterministic and self-contained (stdlib only): anyone can re-run this to
recompute -- and therefore audit -- every expected value. Moduli are primes so
the vectors match the Miller-Rabin use case (a 1024/1536-bit prime p).

    python gen_modexp_vectors.py            # prints and rewrites modexp_test_vectors.txt
"""

import hashlib
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "modexp_test_vectors.txt")


def prng(seed):
    """SHA256(seed || counter) byte stream."""
    state = {"c": 0}

    def nxt(n):
        out = b""
        while len(out) < n:
            state["c"] += 1
            out += hashlib.sha256(seed + state["c"].to_bytes(4, "big")).digest()
        return out[:n]

    return nxt


def is_prime(n, bases=(2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53)):
    if n < 2:
        return False
    for p in bases:
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in bases:
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def gen_prime(bits, seed):
    nxt = prng(seed)
    while True:
        c = int.from_bytes(nxt(bits // 8), "big") | (1 << (bits - 1)) | 1
        if is_prime(c):
            return c


def hexbe(v, nbytes):
    return v.to_bytes(nbytes, "big").hex()


def build_cases():
    cases = []
    for limbs in (4, 6, 8):
        nbytes = limbs * 32
        n = gen_prime(nbytes * 8, b"mod-%d" % limbs)
        rng = random.Random(1000 + limbs)
        base = rng.randrange(2, n - 1)
        exp = rng.randrange(1 << (nbytes * 8 - 1), n)   # top bit set
        cases.append(dict(tag="N%dB_random" % nbytes, nbytes=nbytes,
                          n=n, base=base, exp=exp, out=pow(base, exp, n)))

    n4 = cases[0]["n"]
    for tag, b, e in (("N4B_base1", 1, 12345),
                      ("N4B_base0", 0, 12345),
                      ("N4B_exp0", 987654321, 0),
                      ("N4B_exp1", 987654321, 1),
                      ("N4B_basenm1", n4 - 1, 777)):
        cases.append(dict(tag=tag, nbytes=128, n=n4, base=b, exp=e,
                          out=pow(b, e, n4)))
    return cases


def main():
    lines = []
    for c in build_cases():
        nb = c["nbytes"]
        lines.append("# %s  (%d-byte modulus)" % (c["tag"], nb))
        lines.append("n_be    = %s" % hexbe(c["n"], nb))
        lines.append("base_be = %s" % hexbe(c["base"], nb))
        lines.append("exp_be  = %s" % hexbe(c["exp"], nb))
        lines.append("out_be  = %s" % hexbe(c["out"], nb))
        lines.append("")
    text = "\n".join(lines)
    sys.stdout.write(text)
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    sys.stderr.write("\nwrote %s (%d cases)\n" % (OUT, len(lines) // 6))


if __name__ == "__main__":
    main()
