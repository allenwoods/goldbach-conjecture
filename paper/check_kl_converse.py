"""Reproduce the one-slice counterexample of §6.3 (standard library only).

Use u = 1/m^2. Both laws are exact empirical distributions on m^6
observations. Only the evaluation of the natural logarithm is numerical.
"""
from decimal import Decimal, localcontext
from fractions import Fraction


def check(m, c=1):
    """Return (max relative cell error, D/K, chi^2/K) for h = c*u^(5/2)."""
    if not isinstance(m, int) or m < 2 or not isinstance(c, int) or c < 1:
        raise ValueError("use integers m >= 2 and c >= 1")
    u = Fraction(1, m**2)
    k = u**3
    h = Fraction(c, m**5)
    delta = {"110": h, "000": h, "100": -h, "010": -h}
    cells = [f"{i:03b}" for i in range(8)]
    q = {x: u**x.count("1") * (1-u)**x.count("0") for x in cells}
    p = {x: q[x] + delta.get(x, 0) for x in cells}
    if min(p.values()) <= 0:
        raise ValueError("increase m to ensure positivity")
    for law in (q, p):
        assert sum(law.values()) == 1
        assert all((a*m**6).denominator == 1 for a in law.values())
        assert law["111"] == k
        for i in range(3):
            assert sum(law[x] for x in cells if x[i] == "1") == u
    rho = max(abs(p[x]/q[x] - 1) for x in cells)
    assert rho == Fraction(c, m)/(1-u)
    chi = sum((p[x]-q[x])**2/q[x] for x in cells)
    assert chi/k == c**2/(1-u)**3

    with localcontext() as ctx:
        ctx.prec = 50 + 6 * len(str(m))

        def dec(f):
            return Decimal(f.numerator) / f.denominator

        kl = sum(dec(p[x]) * dec(p[x]/q[x]).ln() for x in cells)
        # The second derivative of (1+v)ln(1+v) is 1/(1+v).
        if rho < 1:
            assert dec(chi/(2*(1+rho))) <= kl <= dec(chi/(2*(1-rho)))
        return dec(rho), kl/dec(k), dec(chi/k)


if __name__ == "__main__":
    print("      c          u     max|P/Q-1|             D/K         chi^2/K")
    for coefficient in (1, 2):
        for j in (1, 2, 3, 4, 6):
            err, ratio, chi_ratio = check(10**j, coefficient)
            print(f"{coefficient:7d}   1e-{2*j:<4d}  {err:13.8f}   {ratio:13.10f}   {chi_ratio:13.10f}")
