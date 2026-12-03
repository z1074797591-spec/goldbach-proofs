"""Exact finite checks for the prime-fibre covariance calculation."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod


def subsets(values):
    return [s for k in range(len(values) + 1) for s in combinations(values, k)]


def tensor_check():
    primes = (2, 3, 5, 7)
    supports = subsets(primes)
    checks = 0
    for model, tilted in product(("tilt", "sift"), supports):
        prob = {p: F(1, p) for p in primes}
        for p in tilted:
            prob[p] = F(1, p-1) if model == "sift" else F(p, p*p-p+1)
        for primitive in (False, True):
            centre = {p: F(1, p-int(primitive)) for p in primes}
            rows = []
            for bits in product((0, 1), repeat=len(primes)):
                y = dict(zip(primes, bits))
                mass = prod(prob[p] if y[p] else 1-prob[p] for p in primes)
                rows.append((mass, [prod(y[p]-centre[p] for p in s) for s in supports]))
            for i, d in enumerate(supports):
                for j, e in enumerate(supports):
                    gram = sum(mass*v[i]*v[j] for mass, v in rows)
                    shared, diff = set(d)&set(e), set(d)^set(e)
                    bound = F(1, prod(shared)*prod(p*(p-1) for p in diff))
                    assert abs(gram) <= bound
                    if model == "sift" and primitive and diff.intersection(tilted):
                        assert gram == 0
                    checks += 1
    return checks


def progression_check():
    # Two independent evaluations: enumerate a complete period and use local means.
    small = (2, 3, 5, 7)
    period = prod(small)
    checks = 0
    for q in (11, 13):
        for n, j in ((44, 3), (52, 5), (38, 9), (62, 1)):
            if gcd(n*j, q) != 1:
                continue
            residue = n*pow(j, -1, q) % q
            good = [s for s in subsets(small) if gcd(prod(s), n*j) == 1]
            for sift in ((3,), (5, 7), small):
                for primitive in (False, True):
                    centre = {p: F(1, p-int(primitive)) for p in small}
                    def polynomial(y):
                        return sum((-1)**len(s)*prod(y[p]-centre[p] for p in s) for s in good)
                    observed = F(0)
                    for k in range(period):
                        x = residue + q*k
                        if gcd(x, prod(sift)) == 1:
                            observed += polynomial({p: int((n-j*x) % p == 0) for p in small})**2
                    allowed = [p for p in small if gcd(p,n*j) == 1]
                    expected = F(0)
                    for bits in product((0, 1), repeat=len(allowed)):
                        mass = F(1)
                        for p,b in zip(allowed,bits):
                            rho = F(1, p-int(p in sift))
                            mass *= rho if b else 1-rho
                        expected += mass*polynomial(dict(zip(allowed,bits)))**2
                    assert observed/period == expected*prod(F(p-1,p) for p in sift)
                    checks += 1
    return checks


if __name__ == "__main__":
    print("Tensor Gram entries:", tensor_check())
    print("Sifted progression periods:", progression_check())
