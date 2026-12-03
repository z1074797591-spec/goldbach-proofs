"""Exact checks for coprime front factors, divisor masks, and Poisson degrees."""

from fractions import Fraction
from functools import cache
from math import gcd

from verify_type2_coprime_prefix import mu, phi, prefix, ramanujan_ratio


@cache
def divisors(n):
    return tuple(d for d in range(1, n + 1) if n % d == 0)


def check_totient_prefix():
    count = 0
    for modulus in range(1, 33):
        for cap in range(1, 65):
            direct = sum(Fraction(mu(m), phi(m)) for m in range(1, cap + 1)
                         if gcd(modulus, m) == 1)
            factored = sum(Fraction(mu(b), b * phi(b)) * prefix(cap // b, b * modulus)
                           for b in range(1, cap + 1) if gcd(modulus, b) == 1)
            assert direct == factored
            count += 1
    return count


def primitive_kernel(d, z, target):
    if gcd(d, z) != 1:
        return Fraction(0)
    product = Fraction(1)
    for p in divisors(d):
        if p > 1 and phi(p) == p - 1:
            product *= int((target - z) % p == 0) - Fraction(1, p - 1)
    return product


def check_dictionary():
    count = 0
    for d in range(1, 48):
        if mu(d) == 0:
            continue
        for target in (1, 6, 13, 21):
            if gcd(d, target) != 1:
                continue
            for z in range(0, 3 * d + 1):
                primitive = [(t, d // t, primitive_kernel(t, z, target)) for t in divisors(d)]
                additive = sum(value / (b * phi(b)) for _, b, value in primitive
                               if gcd(z, b) == 1)
                indicator = sum(value / phi(b) for _, b, value in primitive
                                if gcd(z, b) == 1)
                assert additive == (ramanujan_ratio(d, target - z) if gcd(d, z) == 1 else 0)
                assert indicator == int((target - z) % d == 0)
                count += 1
    return count


def check_masks():
    count = 0
    for a in range(1, 46):
        for b in range(a, 46):
            m = gcd(a, b)
            for cap in (1, 2, 5, 16):
                actual = sum(mu(d // r) for d in divisors(m) for r in divisors(d) if r <= cap)
                assert actual == int(m <= cap)
                count += 1
    return count


def check_degrees():
    count = 0
    for f in range(2, 41):
        for k in range(1, f):
            if gcd(f, k) != 1:
                continue
            for h in range(-40, 41):
                neighbors = {}
                for fp in range(f, 2 * f):
                    g = gcd(f, fp)
                    a, b = f // g, fp // g
                    if (k * b - h) % a:
                        continue
                    kp = ((k * b - h) // a) % fp
                    if gcd(kp, fp) != 1:
                        continue
                    period = f * b
                    assert (k * b - kp * a - h) % period == 0
                    assert g not in neighbors
                    neighbors[g] = fp
                count += 1
    return count


def valuation_terms(n):
    terms = [(1, 1, 1)]
    remaining = n
    for p in range(2, n + 1):
        power = 0
        while remaining % p == 0:
            remaining //= p
            power += 1
        if power == 0:
            continue
        local = [(p**i, p ** (power - i), 1) for i in range(power + 1)]
        local += [(p**i, p ** (power + 1 - i), -1) for i in range(1, power + 1)]
        terms = [(u * up, v * vp, sign * signp) for u, v, sign in terms
                 for up, vp, signp in local]
    return terms


def check_product_masks():
    count = 0
    for n in range(1, 42):
        terms = valuation_terms(n)
        for j in range(1, 25):
            for jp in range(1, 25):
                result = sum(sign for u, v, sign in terms if j % u == 0 and jp % v == 0)
                assert result == int(j * jp % n == 0)
                count += 1
    return count


if __name__ == "__main__":
    print(f"Totient prefix factorizations: {check_totient_prefix()}")
    print(f"Additive and primitive identities: {check_dictionary()}")
    print(f"Greatest common divisor mask inversions: {check_masks()}")
    print(f"Primitive Poisson degree checks: {check_degrees()}")
    print(f"Separated product masks: {check_product_masks()}")
