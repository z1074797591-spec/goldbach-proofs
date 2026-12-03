"""Exact checks of the reflected progression mean and prime-divisor row."""
from fractions import Fraction
from math import gcd, lcm, prod
from random import Random


def factors(x):
    ans = {}
    p = 2
    while p * p <= x:
        while x % p == 0:
            ans[p] = ans.get(p, 0) + 1
            x //= p
        p += 1
    if x > 1:
        ans[x] = 1
    return ans


def mu(x):
    fs = factors(x)
    return 0 if any(k > 1 for k in fs.values()) else (-1) ** len(fs)


def c(s, x):
    return prod((p - 1 if x % p == 0 else -1) for p in factors(s))


def check():
    rng = Random(7429)
    mean_cases = interval_cases = row_cases = 0
    for U in range(1, 12):
        sf = [d for d in range(1, U + 1) if mu(d)]
        period = lcm(*sf)
        W = [-sum(mu(d) for d in sf if x % d == 0) for x in range(period)]
        S = {s: sum(Fraction(mu(d), d) for d in sf if d % s == 0) for s in sf}
        for _ in range(230):
            b = rng.randrange(1, 90)
            a, n = rng.randrange(-100, 150), rng.randrange(1, 260)
            local = [t for t in sf if all(b % p == 0 for p in factors(t))]
            def side(u, x):
                return sum(c(t, x) * S[t * u] for t in local if t * u <= U)
            expected = sum(c(u, n) * side(u, a) * side(u, n - a)
                           for u in sf if gcd(u, b) == 1)
            length = period // gcd(period, b)
            values = [W[(a + b * k) % period] * W[(n - a - b * k) % period]
                      for k in range(length)]
            assert Fraction(sum(values), length) == expected
            mean_cases += 1
            for _ in range(3):
                start, H = rng.randrange(-250, 250), rng.randrange(1, 400)
                total = sum(values[k % length] for k in range(start, start + H))
                assert abs(total - H * expected) <= len(sf) ** 2
                interval_cases += 1
        for m in range(1, 1201):
            # Compare every prime's logarithm as a separate formal coordinate.
            for q, mult in factors(m).items():
                if q <= U:
                    continue
                a = m // q
                raw = sum(mu(d) for d in range(U + 1, a + 1) if a % d == 0)
                assert raw == W[m % period] + int(a == 1)
                proper = [q ** k for k in range(2, m.bit_length() + 1)
                          if m % (q ** k) == 0]
                assert mult - len(proper) == 1
                row_cases += 1
    density_cases = 0
    for a in range(1, 16):
        for c0 in range(1, 16):
            if gcd(a, c0) != 1:
                continue
            for n in range(1, 51):
                p0 = (n * pow(a, -1, c0)) % c0 if c0 > 1 else 0
                q0 = (n - a * p0) // c0
                for ell in (2, 3, 5, 7, 11):
                    roots = sum((p0 + c0 * k) * (q0 - a * k) % ell == 0
                                for k in range(ell))
                    expected = (ell if gcd(a * c0, n) % ell == 0 else
                                1 if a * c0 * n % ell == 0 else 2)
                    assert roots == expected
                    density_cases += 1
    print(f"{mean_cases} exact period means, {interval_cases} interval bounds, "
          f"{row_cases} prime-divisor coefficients, {density_cases} local root counts")


if __name__ == "__main__":
    check()
