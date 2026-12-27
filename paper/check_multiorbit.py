"""Pure-stdlib verification script for Appendix I (Residual Entropy Geometry).

Verifies finite identities and empirical sparse-family diagnostics:
  1. Multi-orbit CRT & primitive real-character double/triple cancellation (W | N).
  2. Arbitrary even N (W ∤ N) 1x1 constancy & grouped singular-series identity.
  3. Fourier / reflection odd-projection / Bhattacharyya identity & truncated singular sum.
  4. Base-(hp) Newton power-sum no-carry collision probability C_h <= h!/p^h
     and empirical W=30 (8-orbit) entropy on N_a = N_0 + 30 m_a (h=3, p=7).
  5. Empirical quadratic sparse sequence N = 2 m^2 (500 <= m <= 707) and
     prime-square neighborhood m_p = 10^6 + 2 p^2 (Y < p <= 2Y, Y = 10^3 / ln(10^6)).

Run with: python3 paper/check_multiorbit.py (do not use -O).
"""

from cmath import exp as cexp, pi
from collections import Counter
from itertools import combinations_with_replacement
from math import comb, exp, factorial, gcd, isqrt, lcm, log, sqrt


def sieve(limit):
    prime = bytearray(b"\x01") * (limit + 1)
    prime[0:2] = b"\x00\x00"
    for p in range(2, isqrt(limit) + 1):
        if prime[p]:
            prime[p * p :: p] = bytes((limit - p * p) // p + 1)
    return prime


def odd_prime_factors(n):
    res = []
    d = 3
    while d * d <= n:
        if n % d == 0:
            res.append(d)
            while n % d == 0:
                n //= d
        d += 2
    if n > 1 and n % 2 == 1:
        res.append(n)
    return res


def mu(n):
    res = 1
    d = 2
    while d * d <= n:
        if n % d == 0:
            n //= d
            if n % d == 0:
                return 0
            res = -res
        d += 1
    if n > 1:
        res = -res
    return res


def phi(n):
    return sum(1 for u in range(n) if gcd(u, n) == 1)


def ramanujan(q, n):
    return sum(cexp(-2j * pi * a * n / q) for a in range(q) if gcd(a, q) == 1)


def real_char(odd_r, two_r, two_kind, u):
    if gcd(odd_r * two_r, u) > 1:
        return 0
    c = 1
    if two_r == 4:
        c *= 1 if u % 4 == 1 else -1
    elif two_r == 8:
        if two_kind == 0:
            c *= 1 if u % 8 in (1, 7) else -1
        else:
            c *= 1 if u % 8 in (1, 3) else -1
    for p in odd_prime_factors(odd_r):
        c *= 1 if pow(u % p, (p - 1) // 2, p) == 1 else -1
    return c


def check_multiorbit_double_cancel():
    total = 0
    nonzero_mixed = 0
    for W in (6, 10, 14, 30):
        good = [t for t in range(W) if gcd(t, W) == 1]
        for q in range(1, 46):
            Q = lcm(q, W)
            units = [u for u in range(Q) if gcd(u, Q) == 1]
            odd_Q = Q
            while odd_Q % 2 == 0:
                odd_Q //= 2
            odd_divs = [1]
            for p in odd_prime_factors(odd_Q):
                odd_divs += [d * p for d in odd_divs]
            for a in range(1, q + 1):
                if gcd(a, q) != 1:
                    continue
                phases = {u: cexp(2j * pi * ((a * u) % q) / q) for u in units}
                U = {t: 0j for t in good}
                for u in units:
                    U[u % W] += phases[u]
                u_prods = [U[t] * U[(-t) % W] for t in good]
                assert max(abs(x - u_prods[0]) for x in u_prods) < 1e-8
                for odd_r in odd_divs:
                    for two_r, two_kind in ((1, 0), (4, 0), (8, 0), (8, 1)):
                        r = odd_r * two_r
                        if Q % r != 0:
                            continue
                        V = {t: 0j for t in good}
                        for u in units:
                            V[u % W] += real_char(odd_r, two_r, two_kind, u) * phases[u]
                        v_prods = [V[t] * V[(-t) % W] for t in good]
                        assert max(abs(x - v_prods[0]) for x in v_prods) < 1e-8
                        r_W_odd = gcd(odd_r, W // 2)
                        r0 = odd_r // r_W_odd
                        k2 = 0
                        tmp = Q
                        while tmp % 2 == 0:
                            k2 += 1
                            tmp //= 2
                        if k2 >= 4 or any(q % (p * p) == 0 for p in odd_prime_factors(W)):
                            assert max(abs(V[t]) for t in good) < 1e-8
                        else:
                            assert max(abs(V[t]) for t in good) <= (2 ** (k2 - 1)) * sqrt(r0) + 1e-7
                        cross = [U[t] * V[(-t) % W] + U[(-t) % W] * V[t] for t in good]
                        if r_W_odd == 1:
                            assert max(abs(x - cross[0]) for x in cross) < 1e-8
                        else:
                            psi_neg1 = 1
                            for p in odd_prime_factors(r_W_odd):
                                if p % 4 == 3:
                                    psi_neg1 *= -1
                            if psi_neg1 == -1:
                                assert max(abs(x) for x in cross) < 1e-8
                            elif max(abs(x - cross[0]) for x in cross) > 1e-7:
                                nonzero_mixed += 1
                        total += 1
    print(f"[1] W|N CRT double/triple cancellation: {total} checks OK (nonzero mixed: {nonzero_mixed})")


def check_arbitrary_even_singular():
    const_checks = 0
    for W in (6, 10, 14, 30):
        for N in range(2, 2 * W + 2, 2):
            good = [t for t in range(W) if gcd(t, W) == 1 and gcd((N - t) % W, W) == 1]
            for q in range(1, 46):
                Q = lcm(q, W)
                units = [u for u in range(Q) if gcd(u, Q) == 1]
                for a in range(1, q + 1):
                    if gcd(a, q) != 1:
                        continue
                    U = {t: 0j for t in range(W)}
                    for u in units:
                        U[u % W] += cexp(2j * pi * ((a * u) % q) / q)
                    prods = [U[t] * U[(N - t) % W] for t in good]
                    assert max(abs(x - prods[0]) for x in prods) < 1e-8
                    const_checks += 1

    group_checks = 0
    for W in (6, 10, 30):
        qW_list = [d for d in range(1, W + 1) if W % d == 0]
        for N in (16, 20, 28, 30, 42):
            good = [t for t in range(W) if gcd(t, W) == 1 and gcd((N - t) % W, W) == 1]
            PhiW = len(good)
            SW = sum((mu(qW) ** 2 * ramanujan(qW, N)) / (phi(qW) ** 2) for qW in qW_list)
            assert abs(SW - (W * PhiW) / (phi(W) ** 2)) < 1e-9
            for q_prime in range(1, 30):
                if gcd(q_prime, W) != 1:
                    continue
                total_t = {t: 0j for t in good}
                for qW in qW_list:
                    q = qW * q_prime
                    Q = W * q_prime
                    units = [u for u in range(Q) if gcd(u, Q) == 1]
                    phiQ = len(units)
                    for a in range(q):
                        if gcd(a, q) != 1:
                            continue
                        U = {t: 0j for t in range(W)}
                        for u in units:
                            U[u % W] += cexp(2j * pi * ((a * u) % q) / q) / phiQ
                        phaseN = cexp(-2j * pi * a * N / q)
                        for t in good:
                            total_t[t] += U[t] * U[(N - t) % W] * phaseN
                expected = (W / (phi(W) ** 2)) * (mu(q_prime) ** 2 * ramanujan(q_prime, N)) / (phi(q_prime) ** 2)
                for t in good:
                    assert abs(total_t[t] - expected) < 1e-9
                group_checks += 1
    print(f"[2] Arbitrary even N: {const_checks} 1x1 constancy checks, {group_checks} grouped singular-series checks OK")


def check_bhattacharyya_and_singular(prime):
    primes = [p for p, fl in enumerate(prime) if fl]
    # Check Fourier = reflection odd projection = Bhattacharyya overlap for even N in [10, 200]
    checked = 0
    for n in range(10, 201, 2):
        units = [u for u in range(1, n) if gcd(u, n) == 1]
        f = {u: (1.0 if prime[u] else 0.0) for u in units}
        Z = sum(v * v for v in f.values())
        overlap = sum(f[u] * f[n - u] for u in units) / Z
        odd_norm = sum(((f[u] - f[n - u]) / 2.0) ** 2 for u in units)
        bhatt = sum(sqrt((f[u] ** 2 / Z) * (f[n - u] ** 2 / Z)) for u in units)
        assert abs(overlap - (1.0 - 2.0 * odd_norm / Z)) < 1e-12
        assert abs(overlap - bhatt) < 1e-12
        # Check Fourier extraction at 2n roots of unity
        ps = [p for p in primes if p < n]
        size = 2 * n
        roots = [cexp(2j * pi * k / size) for k in range(size)]
        tot = sum(sum(roots[p * k % size] for p in ps) ** 2 * roots[-n * k % size] for k in range(size)) / size
        r_count = sum(1 for p in ps if prime[n - p])
        assert abs(tot - r_count) < 1e-8
        checked += 1

    # Truncated singular-series positive lower bound
    small_ps = [p for p in primes if p <= 120]
    terms = []
    for q in range(1, 121):
        facs = [p for p in small_ps if p <= q and q % p == 0]
        if any(q % (p * p) == 0 for p in facs):
            continue
        terms.append(facs)
    lower = 2.0 - exp(pi * pi / 24.0)
    for n in range(2, 501, 2):
        partial = 0.0
        for facs in terms:
            t = 1.0
            for p in facs:
                t *= ((p - 1) if n % p == 0 else -1) / ((p - 1) ** 2)
            partial += t
            assert partial >= lower - 1e-12
    print(f"[3] Three-representation identity: {checked} even targets OK; truncated singular lower bound >= {lower:.6f} OK")


def offsets(h, p, prime):
    assert p > h and prime[p]
    base = h * p
    return [sum(pow(a, j, p) * (base ** (j - 1)) for j in range(1, h + 1)) for a in range(p)]


def distinct_prime_factors(n):
    res = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            res.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        res.append(n)
    return res


def count_coprime_mod(n, W, t, cop_divs):
    """Exact count of 1 <= x < n with gcd(x, n) == 1 and x % W == t."""
    if gcd(t, gcd(n, W)) != 1:
        return 0
    total = 0
    limit = n - 1
    for d, sgn in cop_divs:
        # x = t + k*W <= limit and d | x. Since gcd(d, W) = 1, solve t + k*W = 0 (mod d).
        invW = pow(W, -1, d)
        r = (-t * invW) % d
        # smallest x >= 1 with x = t (mod W) and d | x is t + r*W (note t >= 1 if t > 0)
        x0 = t + r * W
        if x0 == 0:
            x0 += d * W
        if x0 <= limit:
            total += sgn * ((limit - x0) // (d * W) + 1)
    return total


def compute_decomp(n, W, prime, primes):
    """Exact Proposition C' decomposition (Ihat, psi_s, J_emp, J_eq, r_star) on Omega_n mod W."""
    from bisect import bisect_left
    ps_cop = [p for p in distinct_prime_factors(n) if W % p != 0]
    cop_divs = [(1, 1)]
    for p in ps_cop:
        cop_divs += [(d * p, -sgn) for d, sgn in cop_divs]
    m_cnt = [count_coprime_mod(n, W, t, cop_divs) for t in range(W)]
    l_cnt = [0] * W
    r_cnt = [0] * W
    c_cnt = [0] * W
    hi = bisect_left(primes, n)
    for idx in range(hi):
        p = primes[idx]
        if n % p == 0:
            continue
        t = p % W
        l_cnt[t] += 1
        q = n - p
        if prime[q]:
            c_cnt[t] += 1
            r_cnt[t] += 1
        else:
            # r_cnt counts n - x prime, i.e., x = n - p' => t' = (n - p') % W
            pass
    # Fill r_cnt from prime[q] cleanly by symmetric pass over primes < n
    r_cnt = [0] * W
    for idx in range(hi):
        q = primes[idx]
        if n % q == 0:
            continue
        r_cnt[(n - q) % W] += 1
    phi_n = sum(m_cnt)
    r_star = sum(c_cnt)
    K = 0.0
    I = 0.0
    good_ts = []
    for t in range(W):
        m = m_cnt[t]
        if m == 0:
            continue
        pt = l_cnt[t] / m
        qt = r_cnt[t] / m
        at = c_cnt[t] / m
        bt = pt * qt
        w = m / phi_n
        K += w * bt
        if gcd(t, W) == 1 and gcd((n - t) % W, W) == 1:
            good_ts.append(t)
        obs = (at, pt - at, qt - at, 1.0 - pt - qt + at)
        ind = (bt, pt * (1.0 - qt), (1.0 - pt) * qt, (1.0 - pt) * (1.0 - qt))
        d_t = 0.0
        for o, q in zip(obs, ind):
            if o > 0.0:
                d_t += o * log(o / q)
        I += w * d_t
    R = r_star / phi_n
    s = R / K
    psi_s = s * log(s) - s + 1.0 if s > 0.0 else 1.0
    J_emp = 0.0
    if R > 0.0:
        for t in range(W):
            m = m_cnt[t]
            if m == 0 or c_cnt[t] == 0:
                continue
            nu_t = c_cnt[t] / r_star
            mu_t = (m / phi_n) * ((l_cnt[t] / m) * (r_cnt[t] / m)) / K
            J_emp += s * nu_t * log(nu_t / mu_t)
    J_eq = 0.0
    T_good = sum(c_cnt[t] for t in good_ts)
    if T_good > 0 and good_ts:
        u = 1.0 / len(good_ts)
        for t in good_ts:
            if c_cnt[t] > 0:
                nu_t = c_cnt[t] / T_good
                J_eq += (T_good / (phi_n * K)) * nu_t * log(nu_t / u)
    return I / K, psi_s, J_emp, J_eq, r_star


def check_newton_and_w30(prime, primes):
    print("[4] Base-(hp) Newton power-sum collision bounds:")
    for h, p in ((2, 11), (3, 7), (4, 11), (5, 13)):
        vals = offsets(h, p, prime)
        counter = Counter()
        for xs in combinations_with_replacement(vals, h):
            mult = factorial(h)
            for k in Counter(xs).values():
                mult //= factorial(k)
            counter[sum(xs)] += mult
        inc = sum(c * c for c in counter.values())
        assert len(counter) == comb(p + h - 1, h)
        assert sum(counter.values()) == p ** h
        assert inc <= factorial(h) * (p ** h)
        print(f"    h={h} p={p} distinct={len(counter)} C_h={inc / p**(2*h):.8f} <= h!/p^h={factorial(h) / p**h:.8f}")

    h, p = 3, 7
    b = h * p
    N0 = 60 * (b ** h)
    vals = offsets(h, p, prime)
    rows = []
    for a, off in enumerate(vals):
        n = N0 + 30 * off
        assert n % 30 == 0
        ihat, psi_s, j_emp, j_eq, r_star = compute_decomp(n, 30, prime, primes)
        rows.append((a, n, r_star, ihat, psi_s, j_emp, j_eq))
    mean_ihat = sum(r[3] for r in rows) / len(rows)
    mean_psi = sum(r[4] for r in rows) / len(rows)
    mean_je = sum(r[5] for r in rows) / len(rows)
    mean_ju = sum(r[6] for r in rows) / len(rows)
    min_r = min(r[2] for r in rows)
    print(f"    W=30 (8 orbits) N_0={N0}, p={p}: min(r*)={min_r}, mean(Î_30)={mean_ihat:.6f}, "
          f"mean(ψ)={mean_psi:.6f}, mean(J_30)={mean_je:.6f}, mean(J_30^eq)={mean_ju:.6f}")


def collision_c2(targets):
    k = len(targets)
    sums = Counter(x + y for x in targets for y in targets)
    energy = sum(c * c for c in sums.values())
    return energy / (k ** 4)


def check_sparse_families(prime, primes):
    print("[5] Empirical quadratic sparse families:")
    quad_targets = [2 * m * m for m in range(500, 708)]
    c2_quad = collision_c2(quad_targets)
    q_stats = [compute_decomp(n, 6, prime, primes) for n in quad_targets]
    q_stats_30 = [compute_decomp(n, 30, prime, primes) for n in quad_targets]
    print(f"    N=2m^2 (500<=m<=707, K={len(quad_targets)}, C_2={c2_quad:.6f}): "
          f"min(r*)={min(s[4] for s in q_stats)}, "
          f"W=6 mean(Î)={sum(s[0] for s in q_stats)/len(q_stats):.6f} mean(ψ)={sum(s[1] for s in q_stats)/len(q_stats):.6f} mean(J)={sum(s[2] for s in q_stats)/len(q_stats):.6f}; "
          f"W=30 mean(Î)={sum(s[0] for s in q_stats_30)/len(q_stats_30):.6f} mean(J)={sum(s[2] for s in q_stats_30)/len(q_stats_30):.6f}")

    N0 = 1_000_000
    Y = (N0 ** 0.5) / log(N0)
    ps = [p for p in range(int(Y) + 1, int(2 * Y) + 1) if prime[p]]
    nbhd = [N0 + 2 * p * p for p in ps]
    c2_nbhd = collision_c2(nbhd)
    n_stats = [compute_decomp(n, 6, prime, primes) for n in nbhd]
    n_stats_30 = [compute_decomp(n, 30, prime, primes) for n in nbhd]
    print(f"    m_p=10^6+2p^2 (K={len(nbhd)}, C_2={c2_nbhd:.6f}): "
          f"min(r*)={min(s[4] for s in n_stats)}, "
          f"W=6 mean(Î)={sum(s[0] for s in n_stats)/len(n_stats):.6f} mean(ψ)={sum(s[1] for s in n_stats)/len(n_stats):.6f} mean(J)={sum(s[2] for s in n_stats)/len(n_stats):.6f}; "
          f"W=30 mean(Î)={sum(s[0] for s in n_stats_30)/len(n_stats_30):.6f} mean(J)={sum(s[2] for s in n_stats_30)/len(n_stats_30):.6f}")


def main():
    if not __debug__:
        raise SystemExit("Please run without -O so assertions are active.")
    prime = sieve(1_200_000)
    primes = [p for p, fl in enumerate(prime) if fl]
    # Sanity-check fast compute_decomp against direct brute-force on small even integers
    for n in (100, 110, 210, 1000):
        for W in (6, 30):
            cnt_bf = [0] * W
            for x in range(1, n):
                if gcd(x, n) == 1:
                    cnt_bf[x % W] += 1
            ps_cop = [p for p in distinct_prime_factors(n) if W % p != 0]
            cop_divs = [(1, 1)]
            for p in ps_cop:
                cop_divs += [(d * p, -sgn) for d, sgn in cop_divs]
            cnt_fast = [count_coprime_mod(n, W, t, cop_divs) for t in range(W)]
            assert cnt_bf == cnt_fast, f"Mismatch at n={n}, W={W}: {cnt_bf} vs {cnt_fast}"
    check_multiorbit_double_cancel()
    check_arbitrary_even_singular()
    check_bhattacharyya_and_singular(prime)
    check_newton_and_w30(prime, primes)
    check_sparse_families(prime, primes)


if __name__ == "__main__":
    main()
