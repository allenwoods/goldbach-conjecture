"""计算论文第 3、4.3 节与附录 E 定义的归一化剩余信息量 Î_w(N) 及其命题 C′ 精确分解。

用法：
  python3 paper/compute_info.py 1000000 1000002 10000000 30030000
  python3 paper/compute_info.py --diagnose

对每个偶数 N 和分辨率 w，在 Ω_N = {1 ≤ n ≤ N-1 : gcd(n, N) = 1} 上均匀取 n，
令 ξ = [n 是素数]，η = [N-n 是素数]，τ = n mod W（W 为不超过 w 的素数之积），输出
  Î = I(ξ; η | τ) / K，精确分解 Î = ψ(s) + J + U（s = R/K，J = s·D(ν‖μ)），
  以及 R/K 和 r*(N)。
若环境中未安装 numpy，自动回退至纯 Python 标准库实现。
"""
import math
import random
import statistics
import sys

try:
    import numpy as np
except ImportError:
    np = None


def sieve(n):
    if np is not None:
        s = np.ones(n + 1, dtype=bool)
        s[:2] = False
        for i in range(2, int(n ** 0.5) + 1):
            if s[i]:
                s[i * i :: i] = False
        return s
    s = bytearray([1]) * (n + 1)
    s[:2] = b"\x00\x00"
    for i in range(2, math.isqrt(n) + 1):
        if s[i]:
            s[i * i :: i] = b"\x00" * ((n - i * i) // i + 1)
    return s


def g_term(x, y):
    if x <= 0.0:
        return y
    if y <= 0.0:
        return math.inf
    return x * math.log(x / y) - x + y


def psi(x):
    if x <= 0.0:
        return 1.0
    return x * math.log(x) - x + 1.0


def kl_2x2(a, p, q):
    """D(联合分布 || p⊗q)，联合分布的 (1,1) 格为 a，边缘为 p、q。"""
    cells = [
        (a, p * q),
        (p - a, p * (1.0 - q)),
        (q - a, (1.0 - p) * q),
        (1.0 - p - q + a, (1.0 - p) * (1.0 - q)),
    ]
    return sum(P * math.log(P / Q) for P, Q in cells if P > 0.0)


def primorial(w, isp):
    W = 1
    for p in range(2, w + 1):
        if isp[p]:
            W *= p
    return W


def slice_counts(N, isp, W):
    """返回 (tot, cnt, cx, ce, cb)，均为长度为 W 的整数列表。"""
    if np is not None:
        n = np.arange(1, N)
        n = n[np.gcd(n, N) == 1]
        xi = isp[n]
        eta = isp[N - n]
        t = n % W
        tot = int(len(n))
        cnt = np.bincount(t, minlength=W).tolist()
        cx = np.bincount(t, weights=xi, minlength=W).astype(int).tolist()
        ce = np.bincount(t, weights=eta, minlength=W).astype(int).tolist()
        cb = np.bincount(t, weights=(xi & eta), minlength=W).astype(int).tolist()
        return tot, cnt, cx, ce, cb
    cnt = [0] * W
    cx = [0] * W
    ce = [0] * W
    cb = [0] * W
    tot = 0
    gcd = math.gcd
    for x in range(1, N):
        if gcd(x, N) == 1:
            r = x % W
            p1 = isp[x]
            p2 = isp[N - x]
            cnt[r] += 1
            if p1:
                cx[r] += 1
            if p2:
                ce[r] += 1
            if p1 and p2:
                cb[r] += 1
            tot += 1
    return tot, cnt, cx, ce, cb


def decomp_from_counts(tot, cnt, cx, ce, cb):
    """由分片计数 (tot, cnt, cx, ce, cb) 计算 (Î, ψ(s), J, U, s=R/K, r*)。"""
    W = len(cnt)
    I_val = K_val = R_val = U_raw = 0.0
    for r in range(W):
        m = cnt[r]
        if m == 0:
            continue
        P = m / tot
        p = cx[r] / m
        q = ce[r] / m
        a = cb[r] / m
        I_val += P * kl_2x2(a, p, q)
        K_val += P * p * q
        R_val += P * a
        U_raw += P * (
            g_term(p - a, p * (1.0 - q))
            + g_term(q - a, (1.0 - p) * q)
            + g_term(1.0 - p - q + a, (1.0 - p) * (1.0 - q))
        )
    rstar = int(sum(cb))
    if K_val <= 0.0:
        return math.inf, math.inf, math.inf, math.inf, math.inf, rstar
    s = R_val / K_val
    Ihat = I_val / K_val
    psi_s = psi(s)
    U_val = U_raw / K_val
    if R_val <= 0.0:
        J_val = 0.0
    else:
        D_nu_mu = 0.0
        for r in range(W):
            m = cnt[r]
            if m == 0 or cb[r] == 0:
                continue
            P = m / tot
            nu = (P * (cb[r] / m)) / R_val
            mu = (P * (cx[r] / m) * (ce[r] / m)) / K_val
            D_nu_mu += nu * math.log(nu / mu)
        J_val = s * D_nu_mu
    return Ihat, psi_s, J_val, U_val, s, rstar


def info(N, isp, w):
    W = primorial(w, isp)
    tot, cnt, cx, ce, cb = slice_counts(N, isp, W)
    Ihat, psi_s, J_val, U_val, s, rstar = decomp_from_counts(tot, cnt, cx, ce, cb)
    return W, Ihat, psi_s, J_val, U_val, s, rstar


def _build_discrete_cdf(log_weights):
    m = max(log_weights)
    ws = [math.exp(lw - m) for lw in log_weights]
    z = sum(ws)
    cdf = []
    acc = 0.0
    for w in ws:
        acc += w / z
        cdf.append(acc)
    cdf[-1] = 1.0
    return cdf


def _sample_cdf(ks, cdf, rng):
    u = rng.random()
    lo, hi = 0, len(cdf) - 1
    while lo < hi:
        mid = (lo + hi) // 2
        if cdf[mid] < u:
            lo = mid + 1
        else:
            hi = mid
    return ks[lo]


def _hypergeom_sampler(m, l, r):
    lo = max(0, l + r - m)
    hi = min(l, r)
    if lo == hi:
        return [lo], [1.0]
    lg = math.lgamma
    ks = list(range(lo, hi + 1))
    lws = [
        lg(l + 1) - lg(k + 1) - lg(l - k + 1)
        + lg(m - l + 1) - lg(r - k + 1) - lg(m - l - r + k + 1)
        for k in ks
    ]
    return ks, _build_discrete_cdf(lws)


def _self_pair_sampler(m, l):
    """自反片（m=2M 个元素构成 M 对 disjoint 镜像对，固定 l 个素数标签）的配对数精确分布。"""
    M = m // 2
    lo = max(0, l - M)
    hi = l // 2
    if lo == hi:
        return [2 * lo], [1.0]
    lg = math.lgamma
    ln2 = math.log(2.0)
    ks = list(range(lo, hi + 1))
    lws = [
        lg(M + 1) - lg(k + 1) - lg(M - k + 1)
        + lg(M - k + 1) - lg(l - 2 * k + 1) - lg(M - l + k + 1)
        + (l - 2 * k) * ln2
        for k in ks
    ]
    return [2 * k for k in ks], _build_discrete_cdf(lws)


def perm_baseline(N, tot, cnt, cx, ce, trials=200, seed=42):
    """固定各片边际 (m_t, l_t, r_t) 与反射对称性 (c_{t'} = c_t) 的精确随机置换基线。"""
    W = len(cnt)
    rng = random.Random(seed)
    samplers = []
    for t in range(W):
        m = cnt[t]
        if m == 0:
            continue
        tp = (N - t) % W
        if t < tp:
            ks, cdf = _hypergeom_sampler(m, cx[t], ce[t])
            samplers.append((t, tp, ks, cdf))
        elif t == tp:
            ks, cdf = _self_pair_sampler(m, cx[t])
            samplers.append((t, None, ks, cdf))
    Is = []
    Js = []
    for _ in range(trials):
        cb_sim = [0] * W
        for t, tp, ks, cdf in samplers:
            v = ks[0] if len(ks) == 1 else _sample_cdf(ks, cdf, rng)
            cb_sim[t] = v
            if tp is not None:
                cb_sim[tp] = v
        Ihat, _, J_val, _, _, _ = decomp_from_counts(tot, cnt, cx, ce, cb_sim)
        Is.append(Ihat)
        Js.append(J_val)
    return (
        statistics.mean(Is),
        statistics.pstdev(Is),
        statistics.mean(Js),
        statistics.pstdev(Js),
    )


def run_diagnose():
    bench = [1000000, 1000002, 10000000, 30030000]
    isp = sieve(max(bench))
    print("=== 主表 W = 6 (w = 3) 精确分解：Î = ψ(s) + J + U ===")
    print(f"{'N':>10s}  {'Î':>10s}  {'ψ(s)':>10s}  {'J':>10s}  {'U':>10s}  {'J/Î':>8s}  {'R/K':>8s}  {'r*':>8s}")
    for N in bench:
        _, Ihat, psi_s, J_val, U_val, s, rstar = info(N, isp, 3)
        ratio = 100.0 * J_val / Ihat if Ihat > 0 else 0.0
        print(f"{N:10d}  {Ihat:10.6f}  {psi_s:10.6f}  {J_val:10.6f}  {U_val:10.6f}  {ratio:7.2f}%  {s:8.5f}  {rstar:8d}")

    print("\n=== N = 1,000,000 变模数分解与反射对称固定边际随机置换基线 (200 trials, seed=42) ===")
    N = 1000000
    print(
        f"{'w':>2s}  {'W':>6s}  {'Î':>9s}  {'ψ(s)':>9s}  {'J':>9s}  {'U':>9s}  {'J/Î':>7s}"
        f"  {'E_null[J]±SD':>19s}  {'E_null[Î]±SD':>19s}"
    )
    for w in [3, 7, 11, 13]:
        W = primorial(w, isp)
        tot, cnt, cx, ce, cb = slice_counts(N, isp, W)
        Ihat, psi_s, J_val, U_val, _, _ = decomp_from_counts(tot, cnt, cx, ce, cb)
        Im, Isd, Jm, Jsd = perm_baseline(N, tot, cnt, cx, ce, trials=200, seed=42)
        ratio = 100.0 * J_val / Ihat if Ihat > 0 else 0.0
        print(
            f"{w:2d}  {W:6d}  {Ihat:9.6f}  {psi_s:9.6f}  {J_val:9.6f}  {U_val:9.6f}  {ratio:6.2f}%"
            f"  {Jm:8.6f}±{Jsd:8.6f}  {Im:8.6f}±{Isd:8.6f}"
        )


def main():
    if "--diagnose" in sys.argv[1:]:
        run_diagnose()
        return
    Ns = [int(x) for x in sys.argv[1:]] or [1000000]
    isp = sieve(max(Ns))
    for N in Ns:
        assert N % 2 == 0 and N >= 6
        print(f"N = {N}")
        for w in [1, 2, 3, 5, 7, 11, 13]:
            W, Ihat, psi_s, J_val, U_val, s, r = info(N, isp, w)
            print(
                f"  w={w:2d}  W={W:6d}  Î={Ihat:.5f}  ψ(s)={psi_s:.5f}"
                f"  J={J_val:.5f}  U={U_val:.5f}  R/K={s:.4f}  r*(N)={r}"
            )


if __name__ == "__main__":
    main()
