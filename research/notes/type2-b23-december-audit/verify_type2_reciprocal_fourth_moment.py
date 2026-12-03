"""Exact checks for the cross-modulus reciprocal fourth moment."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod

from verify_type2_coprime_prefix import mu, phi
from verify_type2_double_label import cyclotomic, divide_monic
from verify_type2_masked_poisson import divisors, primitive_kernel


def determinant(j1, j2, j3, j4):
    return (j1 + j2) * j3 * j4 - (j3 + j4) * j1 * j2


def check_collisions():
    checks = 0
    for modulus in range(1, 41):
        data = [(j, pow(j, -1, modulus)) for j in range(9, 18) if gcd(j, modulus) == 1]
        pairs = [(left, right, (l_inv + r_inv) % modulus)
                 for (left, l_inv), (right, r_inv) in product(data, repeat=2)]
        by_sum = Counter(value for _, _, value in pairs)
        determinant_count = 0
        for (j1, j2, s1), (j3, j4, s2) in product(pairs, repeat=2):
            by_determinant = determinant(j1, j2, j3, j4) % modulus == 0
            assert by_determinant == (s1 == s2)
            determinant_count += by_determinant
            checks += 1
        assert determinant_count == sum(count ** 2 for count in by_sum.values())
    return checks


def check_rational_zero():
    checks = 0
    for j1, j2 in product(range(9, 27), repeat=2):
        value = Fraction(1, j1) + Fraction(1, j2)
        a, b = value.numerator, value.denominator
        actual = set()
        for j3, j4 in product(range(9, 27), repeat=2):
            if determinant(j1, j2, j3, j4) == 0:
                assert Fraction(1, j3) + Fraction(1, j4) == value
                actual.add((j3, j4))
            checks += 1
        recovered = set()
        for factor in divisors(b * b):
            j3, remainder3 = divmod(factor + b, a)
            j4, remainder4 = divmod(b * b // factor + b, a)
            if not remainder3 and not remainder4 and 9 <= j3 < 27 and 9 <= j4 < 27:
                recovered.add((j3, j4))
        assert actual == recovered
    return checks


def check_local_constants():
    checks = 0
    for modulus in (2, 3, 5, 6, 7, 10, 15, 21, 30, 35):
        units = [j for j in range(1, modulus) if gcd(j, modulus) == 1]
        for target, j, frequency in product(units[:4], units[:4], range(modulus)):
            diff = [Fraction(0)] * modulus
            for p in range(modulus):
                diff[-frequency * p % modulus] += primitive_kernel(modulus, j * p, target)
            if gcd(frequency, modulus) == 1:
                for h in divisors(modulus):
                    c = modulus // h
                    phase = -frequency * target * pow(h * j, -1, c) * h % modulus
                    phi_h = sum(gcd(r, h) == 1 for r in range(h))
                    diff[phase] -= Fraction(1, phi_h)
            assert not any(divide_monic(diff, cyclotomic(modulus))[1])
            checks += 1
    return checks


def ramanujan(modulus, value):
    return sum(d * mu(modulus // d) for d in divisors(gcd(modulus, value)))


def check_shifted_branches():
    branch_checks = interval_checks = kernel_checks = 0
    for f in (1, 2, 3, 5, 6, 10, 15, 21, 30, 35):
        units = [a for a in range(f) if gcd(a, f) == 1]
        sample = units[:3]
        for j, target, k in product(sample, sample, (-f - 1, -1, 0, 1, f + 2)):
            inverted = [Fraction(0)] * f
            for h in divisors(f):
                c = f // h
                phase_offset = h * target * pow(h * j, -1, c)
                period = []
                for p in range(f):
                    coefficients = [0] * f
                    for a in units:
                        coefficients[a * (p + k - phase_offset) % f] += 1
                    value = ramanujan(h, p + k) * ramanujan(c, j * (p + k) - target)
                    coefficients[0] -= value
                    assert not any(divide_monic(coefficients, cyclotomic(f))[1])
                    inverted[p] += Fraction(value, f * phi(h))
                    period.append(abs(value))
                    branch_checks += 1

                prefix = [0]
                for value in period * 3:
                    prefix.append(prefix[-1] + value)
                divisor_count = len(divisors(h)) * len(divisors(c))
                for start in range(f):
                    for length in range(2 * f + 2):
                        mass = prefix[start + length] - prefix[start]
                        assert mass <= (length + f) * divisor_count
                        interval_checks += 1
            for p, value in enumerate(inverted):
                assert value == primitive_kernel(f, j * (p + k), target)
                kernel_checks += 1
    return branch_checks, interval_checks, kernel_checks


def check_prime_gram():
    checks = 0
    for q in (2, 3, 5, 7, 11, 13, 17):
        for x, y in product(range(1, q), repeat=2):
            # Multiply both column vectors by q-1 to keep the polynomial integral.
            coefficients = [0] * q
            for a in range(1, q):
                coefficients[a * (y - x) % q] += (q - 1) ** 2
                coefficients[-a * x % q] += q - 1
                coefficients[a * y % q] += q - 1
                coefficients[0] += 1
            expected = q * int(x == y) - Fraction(q, q - 1)
            coefficients[0] -= (q - 1) ** 2 * expected
            assert not any(divide_monic(coefficients, cyclotomic(q))[1])
            checks += 1
    return checks


def check_tensor_gram():
    diagonal_checks = pair_checks = 0
    short_moduli = (1, 2, 3, 5, 6, 10, 15, 21, 30)
    for d in short_moduli:
        primes = [r for r in divisors(d) if r > 1 and phi(r) == r - 1]
        gamma = prod(r - 1 - Fraction(1, r - 1) for r in primes)
        for j in range(1, d + 1):
            if gcd(j, d) == 1:
                norm = d * sum(primitive_kernel(d, j * z, 1) ** 2 for z in range(d))
                assert norm == gamma
                diagonal_checks += 1
        for q in (3, 5, 7):
            if d % q == 0:
                continue
            f = q * d
            units = [j for j in range(1, f) if gcd(j, f) == 1]
            for target in (1, f - 1):
                columns = {j: [primitive_kernel(f, j * z, target) for z in range(f)]
                           for j in units}
                for j, other in product(units[:3], units):
                    # Plancherel on the original kernel includes all frequencies.
                    # Frequencies outside the unit group vanish by the local projection.
                    actual = f * sum(x * y for x, y in zip(columns[j], columns[other]))
                    expected = prod(r * int((j - other) % r == 0) - Fraction(r, r - 1)
                                    for r in [q, *primes])
                    assert actual == expected
                    pair_checks += 1
    return diagonal_checks, pair_checks


if __name__ == "__main__":
    print(f"Exact modular fourth-moment collisions: {check_collisions()}")
    print(f"Exact rational collision classifications: {check_rational_zero()}")
    print(f"Exact projected Fourier coefficients: {check_local_constants()}")
    branch, interval, kernel = check_shifted_branches()
    print(f"Exact shifted CRT branches: {branch}")
    print(f"Exact moving-interval majorants: {interval}")
    print(f"Exact shifted primitive kernel inversions: {kernel}")
    print(f"Exact prime Gram entries: {check_prime_gram()}")
    diagonal, pair = check_tensor_gram()
    print(f"Exact squarefree tensor Gram diagonals: {diagonal}")
    print(f"Exact composite two-column Gram entries: {pair}")
    assert 2 - 3 * Fraction(41, 80) == Fraction(37, 80)
    assert Fraction(41, 80) - Fraction(1, 2) == Fraction(1, 80)
    print("Exact representative exponents passed")
