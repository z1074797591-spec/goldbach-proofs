"""Exact rational checks for the homogeneous Farey kernel and product cutoff."""

from fractions import Fraction
from math import gcd


def k_integral(k, t):
    """Integrate the defining polynomial in a at s = -k, for k >= 2."""
    low = 1 / (1 + t)
    high = 1 / max(Fraction(1), t)
    return ((1 + t) * (high**k - low**k) / k
            - (high ** (k - 1) - low ** (k - 1)) / (k - 1)) / t


def check_homogeneous_kernel():
    count = 0
    for k in range(2, 5):
        s = -k
        for a in range(1, 25):
            for r in range(1, 25):
                t = Fraction(r, a)
                actual = k_integral(k, t)
                assert k_integral(k, 1 / t) == t ** (1 - s) * actual
                j, i = max(a, r), min(a, r)
                terms = (Fraction(a + r) ** (1 + s) / (a * r)
                         - Fraction(j) ** s / i
                         - (1 + s) * Fraction(j) ** (s - 1))
                assert Fraction(a) ** (s - 1) * actual == terms / (s * (1 + s))
                count += 1
    return count


def mu(n):
    sign = 1
    for d in range(2, n + 1):
        if n % d == 0:
            n //= d
            if n % d == 0:
                return 0
            sign = -sign
    return sign


def phi(n):
    return sum(gcd(a, n) == 1 for a in range(1, n + 1))


def sinc_proxy(z):
    return 1 / (1 + z**2)


def cutoff(q, scale):
    return min(Fraction(1), max(Fraction(0), Fraction(q - scale, scale)))


def check_product_cutoff():
    count = 0
    for m in range(1, 101):
        divisors = [b for b in range(1, m + 1) if m % b == 0]
        for cap in (8, 19, 47, 85):
            for x in (2, 7):
                for scale in (3, 11, 29):
                    left = Fraction(0)
                    for b in divisors:
                        for r in range(1, cap // (m // b) + 1):
                            left += Fraction(mu(r), r) * (
                                cutoff((m // b) * r, scale) - sinc_proxy(Fraction(b, x * r)))
                    right = Fraction(0)
                    for q in range(1, cap + 1):
                        d = q // gcd(q, m)
                        # Independent formula for the Ramanujan coefficient.
                        cq = Fraction(mu(d) * phi(q), phi(d))
                        sinc = sinc_proxy(Fraction(m, x * q))
                        chi = cutoff(q, scale)
                        right += cq / q * (-(1 - chi) * sinc + chi * (1 - sinc))
                    assert left == right, (m, cap, x, scale)
                    count += 1
    return count


if __name__ == "__main__":
    print(f"Exact homogeneous K_s checks: {check_homogeneous_kernel()}")
    print(f"Exact product-cutoff checks: {check_product_cutoff()}")
