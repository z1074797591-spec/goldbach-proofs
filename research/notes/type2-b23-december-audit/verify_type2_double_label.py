"""Exact checks for transported energies and the two-label Fourier identities."""

from collections import defaultdict
from fractions import Fraction
from functools import cache
from itertools import product
from math import gcd, lcm

from verify_type2_coprime_prefix import ramanujan_ratio
from verify_type2_masked_poisson import divisors, primitive_kernel


def divide_monic(poly, divisor):
    remainder = list(poly)
    degree = len(divisor) - 1
    quotient = [0] * max(0, len(poly) - degree)
    for i in range(len(remainder) - 1, degree - 1, -1):
        coefficient = remainder[i]
        quotient[i - degree] = coefficient
        for j, value in enumerate(divisor):
            remainder[i - degree + j] -= coefficient * value
    return tuple(quotient), tuple(remainder[:degree])


@cache
def cyclotomic(n):
    result = (-1,) + (0,) * (n - 1) + (1,)
    for d in divisors(n):
        if d < n:
            result, remainder = divide_monic(result, cyclotomic(d))
            assert not any(remainder)
    return result


def check_two_label_fourier():
    count = 0
    for g, t, u in product((1, 2, 3, 4, 6), (2, 3, 5), (2, 3, 5)):
        if gcd(g, t * u) != 1:
            continue
        gt, gu = g * t, g * u
        period = lcm(gt, gu)
        for k, ell in product((0, 1, t, gt - 1), (0, 1, u, gu - 1)):
            actual = [Fraction(0)] * period
            expected = [Fraction(0)] * period
            scale = g * g * t * u
            for b, c in product(range(gt), range(gu)):
                x, y = b * pow(t, -1, g) % g, c * pow(u, -1, g) % g
                kernel = Fraction((x + 2 * y) % g - 1, scale)
                phase = (-k * b * (period // gt) - ell * c * (period // gu)) % period
                actual[phase] += kernel * ramanujan_ratio(t, b) * ramanujan_ratio(u, c)
            if gcd(k, t) == gcd(ell, u) == 1:
                for x, y in product(range(g), repeat=2):
                    phase = (-(k * x + ell * y) * (period // g)) % period
                    expected[phase] += Fraction((x + 2 * y) % g - 1, scale)
            difference = [a - b for a, b in zip(actual, expected)]
            assert not any(divide_monic(difference, cyclotomic(period))[1])
            count += 1
    return count


def check_local_kloosterman():
    count = 0
    for p in (2, 3, 5, 7, 11):
        for n, k, ell in product(range(1, p), range(p), range(p)):
            actual = [Fraction(0)] * p
            expected = [Fraction(0)] * p
            for x, y in product(range(p), repeat=2):
                actual[(-k * x - ell * y) % p] += primitive_kernel(p, x * y, n)
            if k and ell:
                expected[0] -= Fraction(1, p - 1)
                for x in range(1, p):
                    expected[(x + n * k * ell * pow(x, -1, p)) % p] += 1
            difference = [a - b for a, b in zip(actual, expected)]
            assert not any(divide_monic(difference, cyclotomic(p))[1])
            count += 1
    return count


def check_fiber_energy():
    count = 0
    for j_max, h in product((7, 14, 25, 50), (1, 2, 3, 4)):
        groups = defaultdict(list)
        for j in range(1, j_max + 1):
            for labels in product((2, 3, 5, 7), repeat=h):
                value = j
                for ell in labels:
                    value *= ell
                groups[value].append(Fraction((-1) ** j * j, sum(labels)))
        fiber_cap = max(map(len, groups.values()))
        left = sum(sum(values) ** 2 for values in groups.values())
        right = fiber_cap * sum(x * x for values in groups.values() for x in values)
        assert left <= right
        count += 1
    assert Fraction(119, 512) - Fraction(11, 48) == Fraction(5, 1536)
    assert (Fraction(15, 256) + Fraction(119, 2048)) / 2 == Fraction(239, 4096)
    return count


if __name__ == "__main__":
    print(f"Exact double-label Fourier checks: {check_two_label_fourier()}")
    print(f"Exact centered local Kloosterman checks: {check_local_kloosterman()}")
    print(f"Exact convolution fiber-energy checks: {check_fiber_energy()}")
