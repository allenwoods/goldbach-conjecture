"""Finite checks for the discussion note. Run with Python 3.10+ (stdlib only)."""

from collections import Counter
from cmath import exp as cexp
from fractions import Fraction
from math import exp, gcd, isqrt, log, pi


def sieve(limit):
    prime = bytearray(b"\x01") * (limit + 1)
    prime[0:2] = b"\x00\x00"
    for p in range(2, isqrt(limit) + 1):
        if prime[p]:
            prime[p * p :: p] = bytes((limit - p * p) // p + 1)
    return prime


def channels(n, prime, primes):
    """Unordered pairs first, then restore each ordering exactly once."""
    assert n % 10 == 0 and n > 10
    a = b = 0
    for p in primes:
        if 2 * p > n:
            break
        if prime[n - p]:
            assert p != 5
            multiplicity = 1 if 2 * p == n else 2
            if p % 5 in (1, 4):
                a += multiplicity
            else:
                b += multiplicity
    return a, b


def imbalance(a, b):
    return Fraction(abs(a - b), a + b) if a + b else Fraction(1)


def check_coefficients(prime, primes):
    """At 2n roots of unity a square of degree <= 2n-2 cannot alias."""
    assert imbalance(0, 0) == 1
    assert channels(40, prime, primes) == (2, 4)
    for n in range(10, 201, 2):
        ps = [p for p in range(n) if prime[p]]
        pairs = [p for p in ps if prime[n - p]]
        if n == 10:
            assert pairs == [3, 5, 7]
        size = 2 * n
        roots = [cexp(2j * pi * k / size) for k in range(size)]
        total = difference = 0j
        for k in range(size):
            parts = [0j] * 5
            for p in ps:
                parts[p % 5] += roots[p * k % size]
            phase = roots[-n * k % size]
            total += sum(parts) ** 2 * phase
            difference += 2 * (parts[1] * parts[4] - parts[2] * parts[3]) * phase
        assert abs(total / size - len(pairs)) < 1e-8
        if n > 10 and n % 10 == 0:
            a, b = channels(n, prime, primes)
            assert a + b == len(pairs)
            assert abs(difference / size - (a - b)) < 1e-8

        # Restrict the reflection calculation to units modulo n.
        units = {p for p in ps if gcd(p, n) == 1}
        reflected = {n - p for p in units}
        overlap = len(units & reflected)
        assert 2 * overlap == 2 * len(units) - len(units ^ reflected)
        assert len(pairs) == overlap + prime[n // 2]
        if n == 40:
            assert (overlap, len(units)) == (6, 10)
    print("Fourier coefficients and reflection: 96 even targets, 19 mod-5 differences OK")


def check_singular_sums(primes):
    """Compute every squarefree Ramanujan term as an exact rational number."""
    terms = []
    for q in range(1, 121):
        factors = [p for p in primes if p <= q and q % p == 0]
        if any(q % (p * p) == 0 for p in factors):
            continue
        terms.append(factors)
    lower = 2 - exp(pi * pi / 24)
    for n in range(2, 501, 2):
        partial = Fraction(0)
        for factors in terms:
            term = Fraction(1)
            for p in factors:
                term *= Fraction(p - 1 if n % p == 0 else -1, (p - 1) ** 2)
            partial += term
            assert float(partial) >= lower
    print("Truncated singular sums: 250 even targets, all cutoffs 1..120 OK")


def neighborhood(n, prime, primes):
    y = n ** 0.5 / log(n)
    samples = [p for p in primes if y < p <= 2 * y]
    targets = [n + 10 * p * p for p in samples]
    assert targets and max(targets) <= 2 * n
    pairs = [channels(m, prime, primes) for m in targets]
    biases = [imbalance(a, b) for a, b in pairs]
    center = imbalance(*channels(n, prime, primes))
    k = len(samples)
    mean = sum(biases) / k
    variation = sum(abs(center - x) for x in biases) / k
    assert abs(variation - center) <= mean
    sums = Counter(x + y for x in targets for y in targets)
    diffs = Counter(p * p - q * q for p in samples for q in samples)
    energy = sum(count**2 for count in sums.values())
    assert energy == sum(count**2 for count in diffs.values())
    return k, min(a + b for a, b in pairs), float(mean), Fraction(energy, k**4)


def main():
    if not __debug__:
        raise SystemExit("Please run without -O so assertions are active.")
    centers = (10_000, 100_000, 1_000_000)
    prime = sieve(2 * max(centers))
    primes = [p for p, flag in enumerate(prime) if flag]
    check_coefficients(prime, primes)
    check_singular_sums([p for p in primes if p <= 120])
    print("N         K     min(T)   mean(b)      C2")
    for n in centers:
        k, minimum, mean, collision = neighborhood(n, prime, primes)
        print(f"{n:<9} {k:<5} {minimum:<8} {mean:.9f}  {collision}")


if __name__ == "__main__":
    main()
