"""Exact checks for the finite Fourier fibers and the sparse-frequency cutoffs."""

from fractions import Fraction as F
from itertools import product
from math import gcd

from verify_type2_double_label import cyclotomic, divide_monic


def check_alias_fibers():
    checks = 0
    for g, label in product(range(1, 13), (2, 3, 5, 7)):
        if gcd(g, label) != 1:
            continue
        period = g * label
        for l0, c in product(range(g), range(2 * period)):
            diff = [0] * period
            for l in range(period):
                if l % g == l0 and l % label:
                    diff[l * c % period] += 1
            phase = label * pow(label, -1, g) * l0 * c % period
            diff[phase] -= label * int(c % label == 0) - 1
            assert not any(divide_monic(diff, cyclotomic(period))[1])
            checks += 1
    return checks


def check_rational_neighborhoods():
    checks = 0
    for modulus in range(2, 71):
        units = [a for a in range(1, modulus) if gcd(a, modulus) == 1]
        for numerator in range(1, modulus):
            for distance in (1, 2, 3, 5, 8):
                near = [
                    a
                    for a in units
                    if min(numerator * a % modulus, -numerator * a % modulus) <= distance
                ]
                assert len(near) <= 2 * distance
                checks += 1
    return checks


def check_scale_budgets():
    conductor, prime_length, product_length = F(41, 80), F(3, 4), F(1)
    cutoff, label_size = F(1, 16), F(15, 256)
    full_exponent = cutoff + conductor + prime_length / 2 - product_length
    short_exponent = full_exponent - label_size
    assert full_exponent == -F(1, 20)
    assert short_exponent == -F(139, 1280)
    assert -2 * full_exponent == F(1, 10)
    assert -2 * short_exponent == F(139, 640)


if __name__ == "__main__":
    print(f"Exact Fourier alias fibers: {check_alias_fibers()}")
    print(f"Exact rational neighborhoods: {check_rational_neighborhoods()}")
    check_scale_budgets()
    print("Exact scale budgets passed")
