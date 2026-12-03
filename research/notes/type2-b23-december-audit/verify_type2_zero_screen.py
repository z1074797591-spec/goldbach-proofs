"""Exact checks for the density exponents and the fixed-generator reduction."""

from fractions import Fraction
from itertools import product
from math import gcd

from verify_type2_coprime_prefix import phi


def check_exponents():
    j, p, f, u = map(Fraction, ("1/4", "3/4", "41/80", "1/16"))
    burgess_gain = (j - u) / 4 - 5 * f / 64
    density_cost = f / 2 - p / 3
    assert burgess_gain == Fraction(7, 1024)
    assert density_cost == Fraction(1, 160)
    assert burgess_gain - density_cost == Fraction(3, 5120)
    assert Fraction(37, 64) * f + (u - j) / 4 - p / 3 == -Fraction(3, 5120)
    assert (p / 3 - u) / Fraction(9, 20) == Fraction(5, 12)
    count = 0
    for k in range(2001):
        sigma = Fraction(2, 3) + Fraction(k, 6000)
        density = (3 * (1 - sigma) / (2 - sigma) if sigma <= Fraction(3, 4)
                   else Fraction(241, 100) * (1 - sigma))
        assert density <= Fraction(3, 4)
        assert p * sigma + 2 * f * density <= 2 * p / 3 + 3 * f / 2
        count += 1
    return count


def check_windows():
    count = 0
    for left_edge in (12, 17, 23, 37, 56):
        for right_edge in (31, 52, 68, 101, 163):
            for p_lo, p_hi in ((4, 10), (9, 17), (13, 37)):
                for j in range(1, 24):
                    start = max(Fraction(p_lo), Fraction(left_edge, j))
                    stop = min(Fraction(p_hi), Fraction(right_edge, j))
                    original = [p for p in range(p_lo + 1, p_hi + 1)
                                if left_edge < j * p <= right_edge]
                    exact_interval = [p for p in range(p_lo + 1, p_hi + 1)
                                      if start < p <= stop]
                    assert original == exact_interval
                    count += 1
    return count


def check_generator_collisions():
    count = 0
    for q in range(11, 180):
        if phi(q) != q - 1:
            continue
        for generators in ((2, 3), (2, 3, 5), (3, 5, 7)):
            for r in range(2, 7):
                images = set()
                collision = False
                for exponents in product(range(r), repeat=len(generators)):
                    residue = 1
                    for ell, a in zip(generators, exponents):
                        residue = residue * pow(ell, a, q) % q
                    collision |= residue in images
                    images.add(residue)
                relation = False
                for difference in product(range(1 - r, r), repeat=len(generators)):
                    if not any(difference):
                        continue
                    positive, negative = 1, 1
                    for ell, a in zip(generators, difference):
                        positive *= ell ** max(a, 0)
                        negative *= ell ** max(-a, 0)
                    assert positive != negative
                    relation |= (positive - negative) % q == 0
                assert collision == relation
                for ell in generators:
                    assert gcd(q, ell) == 1
                    for target in range(1, q):
                        rotated = target * pow(ell, -1, q) % q
                        assert rotated != 0 and ell * rotated % q == target
                count += 1
    return count


if __name__ == "__main__":
    print(f"Exact exponent checks: {check_exponents()}")
    print(f"Sharp product-window checks: {check_windows()}")
    print(f"Prime grid collision and local rotation checks: {check_generator_collisions()}")
