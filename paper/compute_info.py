"""计算论文第 5.2 节定义的归一化剩余信息量 Î_w(N)。

用法：python3 paper/compute_info.py 1000000 1000002 10000000 30030000

对每个偶数 N 和分辨率 w，在 Ω_N = {1 ≤ n ≤ N-1 : gcd(n, N) = 1} 上均匀取 n，
令 ξ = [n 是素数]，η = [N-n 是素数]，τ = n mod W（W 为不超过 w 的素数之积），输出
  Î = I(ξ; η | τ) / K，K = Σ_t P(t) p_t q_t，以及 R/K 和 r*(N)。
需要 numpy。
"""
import math
import sys

import numpy as np


def sieve(n):
    s = np.ones(n + 1, dtype=bool)
    s[:2] = False
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]:
            s[i * i :: i] = False
    return s


def kl_2x2(a, p, q):
    """D(联合分布 || p⊗q)，联合分布的 (1,1) 格为 a，边缘为 p、q。"""
    cells = [
        (a, p * q),
        (p - a, p * (1 - q)),
        (q - a, (1 - p) * q),
        (1 - p - q + a, (1 - p) * (1 - q)),
    ]
    return sum(P * math.log(P / Q) for P, Q in cells if P > 0)


def info(N, isp, w):
    n = np.arange(1, N)
    n = n[np.gcd(n, N) == 1]
    xi = isp[n]
    eta = isp[N - n]
    W = 1
    for p in range(2, w + 1):
        if isp[p]:
            W *= p
    t = n % W
    tot = len(n)
    cnt = np.bincount(t, minlength=W)
    cx = np.bincount(t, weights=xi, minlength=W)
    ce = np.bincount(t, weights=eta, minlength=W)
    cb = np.bincount(t, weights=(xi & eta), minlength=W)
    I = K = R = 0.0
    for r in range(W):
        if cnt[r] == 0:
            continue
        P = cnt[r] / tot
        p, q, a = cx[r] / cnt[r], ce[r] / cnt[r], cb[r] / cnt[r]
        I += P * kl_2x2(a, p, q)
        K += P * p * q
        R += P * a
    return W, (I / K if K > 0 else math.inf), R / K, int(cb.sum())


def main():
    Ns = [int(x) for x in sys.argv[1:]] or [1000000]
    isp = sieve(max(Ns))
    for N in Ns:
        assert N % 2 == 0 and N >= 6
        print(f"N = {N}")
        for w in [1, 2, 3, 5, 7, 11, 13]:
            W, Ihat, RK, r = info(N, isp, w)
            print(f"  w={w:2d}  W={W:6d}  Î={Ihat:.5f}  R/K={RK:.4f}  r*(N)={r}")


if __name__ == "__main__":
    main()
