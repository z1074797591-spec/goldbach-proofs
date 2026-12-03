from fractions import Fraction as F
from math import gcd, isqrt


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n):
    sign = 1
    for p in range(2, isqrt(n) + 1):
        if n % p == 0:
            n //= p
            if n % p == 0:
                return 0
            sign = -sign
    return -sign if n > 1 else sign


def thresholds(scale, growth):
    positive_part = max(0, scale - F(1, 3) + 2 * growth)
    poisson = 2 * scale - F(11, 24) - growth - positive_part
    burgess = 3 * scale / 2 - F(25, 96) - growth / 2 - F(9, 4) * positive_part
    return poisson, burgess


def verify_exponents():
    growth = F(1, 4096)
    left = [F(1, 4) + j * F(1, 2400) for j in range(201)]
    right = [F(1, 3) + j * F(1, 3000) for j in range(201)] + [F(59, 168)]
    for a in left:
        poisson_a, burgess_a = thresholds(a, growth)
        assert poisson_a > F(1, 32)
        assert F(1, 3) + growth - F(1, 32) < (1 - a) / 2
        for c in right:
            poisson_c, burgess_c = thresholds(c, growth)
            assert poisson_c > F(1, 16)
            assert F(1, 3) + growth - F(1, 16) < (1 - c) / 2
            assert max(poisson_a, burgess_a) + max(poisson_c, burgess_c) - F(2, 1024) > (
                F(1, 3) + growth + F(1, 512)
            )
    return len(left) * len(right)


def verify_resonance():
    primes = [p for p in range(2, 36) if len(divisors(p)) == 2]
    checks = 0
    for cutoff in range(1, 22):
        for modulus in range(cutoff + 1, 61):
            for prime in primes:
                direct = sum(
                    F(mobius(d), d)
                    for d in range(1, cutoff + 1)
                    if d * prime % modulus == 0
                )
                if modulus % prime:
                    assert direct == 0
                else:
                    h = modulus // prime
                    prefix = sum(
                        F(mobius(j), j)
                        for j in range(1, cutoff // h + 1)
                        if gcd(j, h) == 1
                    )
                    assert direct == F(mobius(h), h) * prefix
                checks += 1
    return checks


def verify_gcd_quotient():
    checks = 0
    for modulus in range(1, 81):
        for a in range(1, 2 * modulus + 1):
            for d in divisors(modulus):
                assert (modulus // gcd(a, modulus)) % (d // gcd(a, d)) == 0
                checks += 1
    return checks


if __name__ == "__main__":
    print(f"Exact exponent pairs: {verify_exponents()}")
    print(f"Exact Poisson resonances: {verify_resonance()}")
    print(f"Exact effective-modulus divisibilities: {verify_gcd_quotient()}")
