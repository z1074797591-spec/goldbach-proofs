"""Finite checks for the one-prime matching and mixed moment obstruction."""
from collections import defaultdict
from fractions import Fraction
from itertools import product


def exact_matching(weights, prime_mask, local_tests):
    prime_mass = sum(w for w, prime in zip(weights, prime_mask) if prime)
    composite_mass = sum(w for w, prime, tests in zip(weights, prime_mask, local_tests)
                         if not prime and not any(tests))
    compensator = Fraction(prime_mass, composite_mass)
    assert 0 <= compensator <= 1
    change = defaultdict(Fraction)
    on_primes = 0
    for weight, prime, tests in zip(weights, prime_mask, local_tests):
        assert not (prime and any(tests))
        perturbation = 1 if prime else (-compensator if not any(tests) else 0)
        assert 0 <= 1 + perturbation <= 2
        assert 0 <= 1 - perturbation <= 2
        delta = 2 * weight * perturbation
        change[tests] += delta
        if prime:
            on_primes += delta
    assert all(total == 0 for total in change.values())
    assert on_primes == 2 * prime_mass


def moment(frequencies, signs):
    ordered_pairs = defaultdict(int)
    for i, first in enumerate(frequencies):
        for j, second in enumerate(frequencies):
            ordered_pairs[first + second] += signs[i] * signs[j]
    return sum(value**2 for value in ordered_pairs.values())


def check():
    matching_cases = 0
    for first, second, extra in product(range(1, 10), repeat=3):
        exact_matching([first, second, first + second + extra, extra],
                       [True, True, False, False],
                       [(False, False)] * 3 + [(False, True)])
        matching_cases += 1

    moment_cases = 0
    for size in range(1, 9):
        for frequencies in ([11 + 5 * k for k in range(size)],
                            [17 + k * k for k in range(size)]):
            reflected = [200 - f for f in frequencies]
            all_moments = []
            for signs in product((-1, 1), repeat=size):
                energy = moment(frequencies, signs)
                assert energy == moment(reflected, signs)
                paired = sum(signs[i] * signs[j]
                             for i, first in enumerate(frequencies)
                             for j, second in enumerate(reflected)
                             if first + second == 200)
                assert paired == size
                all_moments.append(energy)
                moment_cases += 1
            assert Fraction(sum(all_moments), len(all_moments)) == 2 * size**2 - size
    print(f"{matching_cases} exact matches and {moment_cases} exact fourth moments")


if __name__ == "__main__":
    check()
