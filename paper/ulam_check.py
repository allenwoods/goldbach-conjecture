"""论文第 6.4 节（第二稿 6.5 节）的表：按 Hardy–Littlewood 猜想 F 检验三个二次多项式上的素数个数（n ≤ 10⁶）。

纯 Python 标准库实现（无第三方依赖）。
用法：python3 paper/ulam_check.py
输出每个多项式的局部因子之积 C（截断至素数 p ≤ 2×10⁶）、实际素数个数、
猜想 F 的预测值 C · Σ 1/ln f(n)、实际/预测比值，以及不计余数修正的朴素预测 Σ 1/ln f(n)。
"""
import math

X = 10**6
P_LIMIT = 2 * 10**6


def primes_up_to(limit: int) -> list[int]:
    """用埃拉托斯特尼筛法生成不超过 limit 的素数表（纯 bytearray 实现）。"""
    sieve = bytearray(b"\x01") * (limit + 1)
    sieve[0:2] = b"\x00\x00"
    for i in range(2, math.isqrt(limit) + 1):
        if sieve[i]:
            sieve[i * i : limit + 1 : i] = b"\x00" * ((limit - i * i) // i + 1)
    return [i for i, is_p in enumerate(sieve) if is_p]


def is_prime(m: int) -> bool:
    """对 m < 3.317×10²⁴ 确定性成立的 Miller–Rabin 素性检验。"""
    if m < 2:
        return False
    bases = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)
    for p in bases:
        if m % p == 0:
            return m == p
    d = m - 1
    s = 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in bases:
        x = pow(a, d, m)
        if x in (1, m - 1):
            continue
        for _ in range(s - 1):
            x = (x * x) % m
            if x == m - 1:
                break
        else:
            return False
    return True


def root_count_mod_p(f, disc: int, p: int) -> int:
    """计算二次多项式 f(n) ≡ 0 (mod p) 的模 p 根数（对大奇素数使用勒让德符号）。"""
    if p < 2000:
        return sum(1 for r in range(p) if f(r) % p == 0)
    legendre = pow(disc % p, (p - 1) // 2, p)
    if legendre == 1:
        return 2
    if legendre == p - 1:
        return 0
    return 1


def singular_product(f, disc: int, primes: list[int]) -> float:
    """计算截断至 primes 最大值的局部因子之积 C = ∏ (1 - ω_f(p)/p) / (1 - 1/p)。"""
    c = 1.0
    for p in primes:
        w = root_count_mod_p(f, disc, p)
        c *= (1.0 - w / p) / (1.0 - 1.0 / p)
    return c


def main() -> None:
    primes = primes_up_to(P_LIMIT)
    cases = [
        ("n^2+n+41", lambda n: n * n + n + 41, -163),
        ("n^2+n+1", lambda n: n * n + n + 1, -3),
        ("n^2+1", lambda n: n * n + 1, -4),
    ]
    for name, f, disc in cases:
        c = singular_product(f, disc, primes)
        cnt = 0
        naive = 0.0
        for n in range(1, X + 1):
            val = f(n)
            if is_prime(val):
                cnt += 1
            naive += 1.0 / math.log(val)
        pred = c * naive
        print(
            f"{name:10s} C={c:.4f}  actual={cnt}  ConjF={round(pred)}  "
            f"ratio={cnt / pred:.4f}  naive={round(naive)}"
        )


if __name__ == "__main__":
    main()
