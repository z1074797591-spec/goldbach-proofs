"""Exact finite replay of the two Euler-kernel identities in the Zhu review."""

from fractions import Fraction
from math import gcd


def multiplicative_tables(limit):
    divisors = [[] for _ in range(limit + 1)]
    for d in range(1, limit + 1):
        for multiple in range(d, limit + 1, d):
            divisors[multiple].append(d)
    mobius = [0] * (limit + 1)
    phi = [0] * (limit + 1)
    for h in range(1, limit + 1):
        # Dirichlet convolution: mu * 1 = delta, phi * 1 = id.
        mobius[h] = (h == 1) - sum(mobius[d] for d in divisors[h][:-1])
        phi[h] = h - sum(phi[d] for d in divisors[h][:-1])
    primes = [h for h in range(2, limit + 1) if len(divisors[h]) == 2]
    return divisors, mobius, phi, primes


def euler_coefficients(h, modulus, primes):
    general = restricted = Fraction(1)
    remaining = h
    for p in primes:
        if remaining == 1:
            break
        power = 1
        while remaining % p == 0:
            remaining //= p
            power *= p
        if power == 1:
            continue
        if modulus % p == 0:
            general *= Fraction(1, power)
            restricted = Fraction(0)
        else:
            local = Fraction(-1, power * (p - 1))
            general *= local
            restricted *= local
    return general, restricted


def main():
    divisors, mobius, phi, primes = multiplicative_tables(360)
    basic = [Fraction(0)] + [Fraction(mobius[h], h) for h in range(1, 361)]
    count = 0
    for modulus in range(1, 101):
        kernels = [None] + [euler_coefficients(h, modulus, primes) for h in range(1, 361)]
        for h in range(1, 361):
            expected = Fraction(mobius[h], phi[h]) if gcd(h, modulus) == 1 else Fraction(0)
            unrestricted = sum(basic[h // d] * kernels[d][0] for d in divisors[h])
            restricted = sum(
                basic[h // d] * kernels[d][1] for d in divisors[h] if gcd(h // d, modulus) == 1
            )
            if unrestricted != expected or restricted != expected:
                raise AssertionError((modulus, h, expected, unrestricted, restricted))
            count += 1
    print(f"{count} (M, h) pairs, two exact rational convolution identities per pair")


if __name__ == "__main__":
    main()
