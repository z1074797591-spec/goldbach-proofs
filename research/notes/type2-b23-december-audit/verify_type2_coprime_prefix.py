"""Exact checks for the bounded Möbius/Ramanujan reindexing and the centered support."""

from fractions import Fraction
from functools import cache
from math import gcd


@cache
def mu(n):
    sign = 1
    for p in range(2, n + 1):
        if n % p == 0:
            n //= p
            if n % p == 0:
                return 0
            sign = -sign
    return sign


@cache
def phi(n):
    return sum(gcd(a, n) == 1 for a in range(1, n + 1))


@cache
def ramanujan_ratio(d, m):
    reduced = d // gcd(d, m)
    return Fraction(mu(reduced) * phi(d), d * phi(reduced))


@cache
def prefix(cap, modulus):
    return sum((Fraction(mu(r), r) for r in range(1, cap + 1)
                if gcd(r, modulus) == 1), Fraction(0))


def check_expansion():
    count = 0
    for m in range(-25, 26):
        for modulus in range(1, 21):
            for cap in (0, 1, 7, 13, 24, 41):
                direct = sum(mu(v) for v in range(1, cap + 1)
                             if m % v == 0 and gcd(v, modulus) == 1)
                regrouped = sum(mu(d) * ramanujan_ratio(d, m) * prefix(cap // d, d * modulus)
                                for d in range(1, cap + 1) if gcd(d, modulus) == 1)
                assert direct == regrouped, (m, modulus, cap)
                count += 1
    return count


def check_centering():
    count = 0
    for q in (2, 3, 5, 7, 11, 13, 17, 19):
        for n in range(1, q):
            for x in range(1, q):
                total = Fraction(0)
                for j in range(q):
                    kernel = ramanujan_ratio(q, n - j * x)
                    masked = kernel if j != 0 else 0
                    assert masked == kernel + (Fraction(1, q) if j == 0 else 0)
                    total += masked - Fraction(1, q * q)
                assert total == 0
                count += 1
    return count


def check_reduced_frequencies():
    count = 0
    for q in (5, 7, 11):
        for s in range(1, q):
            if mu(s) == 0:
                continue
            for periodic in range(1, 2 * q):
                if periodic % q == 0:
                    continue
                forced = q * (s // gcd(s, periodic))
                for b in range(s):
                    if gcd(b, s) != 1:
                        continue
                    for k in range(1, q):
                        for t in range(periodic):
                            frequency = Fraction(b, s) + Fraction(k, q) + Fraction(t, periodic)
                            assert frequency.denominator % forced == 0
                            count += 1
    return count


if __name__ == "__main__":
    print(f"Exact coprime prefix expansions: {check_expansion()}")
    print(f"Exact masked prime-mode centerings: {check_centering()}")
    print(f"Exact reduced frequency checks: {check_reduced_frequencies()}")
