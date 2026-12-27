import math, os, random

OUT = os.path.dirname(os.path.abspath(__file__))
FONT = 'font-family="Noto Sans CJK SC, PingFang SC, Microsoft YaHei, sans-serif"'


def svg(name, w, h, body, y_shift=0):
    view_h = h - y_shift
    inner = f'<g transform="translate(0,{-y_shift})">\n{body}\n</g>' if y_shift else body
    open(os.path.join(OUT, name), "w").write(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{view_h}" '
        f'viewBox="0 0 {w} {view_h}" {FONT}>\n'
        f'<rect width="{w}" height="{view_h}" fill="white"/>\n{inner}\n</svg>\n'
    )


def isprime(n):
    if n < 2:
        return False
    return all(n % p for p in range(2, int(n ** 0.5) + 1))


def Omega(n):
    c = 0
    p = 2
    while p * p <= n:
        while n % p == 0:
            n //= p
            c += 1
        p += 1
    return c + (1 if n > 1 else 0)


def T(x, y, s, size=14, anchor="start", fill="#222", weight="normal"):
    s = (
        s.replace("−", "-")
        .replace("⋮", "……")
        .replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
    )
    return (
        f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" '
        f'fill="{fill}" font-weight="{weight}">{s}</text>\n'
    )


# ---------- fig1: cover tower ----------
b = ""
cx = 170


def ring(y, k, label, col):
    s = ""
    for i in range(k):
        dy = i * 7
        s += f'<ellipse cx="{cx}" cy="{y-dy}" rx="110" ry="18" fill="none" stroke="{col}" stroke-width="2"/>\n'
    s += T(cx + 130, y - 3 * (k - 1), label, 12.5)
    return s


b += ring(395, 1, "基空间：圆周 S¹", "#333")
b += ring(315, 2, "2 重覆盖（不可约 → 素数 2）", "#c0392b")
b += ring(235, 3, "3 重覆盖（不可约 → 素数 3）", "#c0392b")
b += ring(155, 6, "6 重覆盖 = 2 重与 3 重复合（6 = 2×3）", "#2c3e50")
for y1, y2 in [(375, 340), (295, 263), (215, 200)]:
    b += f'<line x1="{cx}" y1="{y1}" x2="{cx}" y2="{y2}" stroke="#888" stroke-dasharray="4 3"/>\n'
b += T(cx, 92, "⋮　按整除偏序取射影极限", 12.5, "middle")
random.seed(3)
for i in range(64):
    bits = format(i, "06b")
    x = 60
    for j, bit in enumerate(bits):
        x += int(bit) * 110 / (2 ** j)
    b += f'<circle cx="{x+20}" cy="58" r="2" fill="#2c3e50"/>\n'
b += T(cx + 130, 62, "射影极限：螺线管（横截面同胚于 Ẑ）", 12.5)
b += T(20, 444, "对应词典：绕数 ↔ 整数；路径连接 ↔ 加法；覆盖复合 ↔ 乘法；", 12.2, fill="#444")
b += T(20, 464, "不可分解覆盖 ↔ 素数；m 重纤维中的所在叶 ↔ 模 m 同余类。", 12.2, fill="#444")
svg("fig1-tower.svg", 640, 480, b, y_shift=32)


# ---------- fig2: mirror & contact ----------
N = 50
x0 = 40
dx = 11
W = x0 * 2 + dx * (N - 1)
b = ""
yA, yB = 104, 184
b += T(20, yA - 52, "上轨：n 为素数的位置；下轨：反射像 N − n 为素数的位置", 12.5)
for n in range(1, N):
    x = x0 + (n - 1) * dx
    if math.gcd(n, 30) == 1:
        b += f'<rect x="{x-4.5}" y="{yA-12}" width="9" height="24" fill="#f5d7d3"/>\n'
    if math.gcd(N - n, 30) == 1:
        b += f'<rect x="{x-4.5}" y="{yB-12}" width="9" height="24" fill="#d6e4f0"/>\n'
b += f'<line x1="{x0-10}" y1="{yA}" x2="{x0+(N-2)*dx+10}" y2="{yA}" stroke="#999"/>\n'
b += f'<line x1="{x0-10}" y1="{yB}" x2="{x0+(N-2)*dx+10}" y2="{yB}" stroke="#999"/>\n'
for n in range(1, N):
    x = x0 + (n - 1) * dx
    both = isprime(n) and isprime(N - n)
    if both:
        b += f'<rect x="{x-6}" y="{yA-18}" width="12" height="{yB-yA+36}" fill="none" stroke="#27ae60" stroke-width="2.5" rx="4"/>\n'
    if isprime(n):
        b += f'<circle cx="{x}" cy="{yA}" r="4.5" fill="#c0392b"/>\n'
    if isprime(N - n):
        b += f'<circle cx="{x}" cy="{yB}" r="4.5" fill="#2471a3"/>\n'
    if n % 5 == 0:
        b += T(x, yB + 32, str(n), 11, "middle", fill="#666")
mx = x0 + (N / 2 - 1) * dx
b += f'<line x1="{mx}" y1="{yA-28}" x2="{mx}" y2="{yB+20}" stroke="#555" stroke-dasharray="5 4"/>\n'
b += T(mx, yA - 32, "对称轴 N/2", 11.5, "middle", fill="#555")
b += T(20, yB + 58, "绿框：接触点（n 与 N − n 同为素数：3+47, 7+43, 13+37, 19+31 及其反射）。", 12.2, fill="#444")
b += T(20, yB + 78, "浅色底：模 30 互素邻域（W = 30 下局部筛法不可区分的候选集合）。", 12.2, fill="#444")
b += T(20, yB + 98, "上下重叠区域：仅由模 W 同余约束决定的局部独立预测密度 K_w(N)。", 12.2, fill="#444")
svg("fig2-mirror.svg", W + 20, yB + 114, b, y_shift=28)


# ---------- fig3: colours (Liouville parity) ----------
b = ""
y1, y2 = 92, 174
b += T(20, y1 - 30, "上轨：Liouville 奇偶性 λ(n) = (-1)^Ω(n)（红：-1，大圆为素数；蓝：+1）", 12.2)
for n in range(2, N):
    x = x0 + (n - 1) * dx
    col = "#c0392b" if Omega(n) % 2 else "#2471a3"
    r = 5 if isprime(n) else 3
    b += f'<circle cx="{x}" cy="{y1}" r="{r}" fill="{col}"/>\n'
b += T(20, y2 - 30, "下轨：模 30 余数投影（筛法可见层，仅区分 gcd(n, 30) = 1 与否）", 12.2)
for n in range(2, N):
    x = x0 + (n - 1) * dx
    g = "#555" if math.gcd(n, 30) == 1 else "#ccc"
    b += f'<circle cx="{x}" cy="{y2}" r="3.5" fill="{g}"/>\n'
b += T(20, y2 + 40, "Selberg 伪权重 a_n = 1 + λ(n)：在模 d ≤ x^ν 的余数分布上与素数统计特征同构，", 12.2, fill="#444")
b += T(20, y2 + 60, "但其支撑完全落在偶数个素因子（蓝色，λ = +1）上，不含任何素数。", 12.2, fill="#444")
b += T(20, y2 + 80, "因此仅依赖余数投影的论证无法将真素数与伪权重分离（奇偶障碍）。", 12.2, fill="#444")
svg("fig3-colour.svg", W + 80, y2 + 98, b, y_shift=32)


# ---------- fig4: psi curve ----------
Wd, Ht = 640, 380
ox, oy = 70, 318
sx, sy = 200, 220


def P(x, y):
    return (ox + x * sx, oy - y * sy)


b = ""
b += f'<line x1="{ox}" y1="{oy}" x2="{ox+2.6*sx}" y2="{oy}" stroke="#333"/>\n'
b += f'<line x1="{ox}" y1="{oy}" x2="{ox}" y2="{oy-1.2*sy}" stroke="#333"/>\n'
pts = []
for i in range(0, 261):
    x = i / 100
    y = (x * math.log(x) if x > 0 else 0) - x + 1
    if y <= 1.18:
        pts.append(P(x, y))
b += '<polyline fill="none" stroke="#2471a3" stroke-width="2.5" points="' + " ".join(
    f"{a:.1f},{c:.1f}" for a, c in pts
) + '"/>\n'
xa, ya = P(0, 1)
xb, yb = P(2.6, 1)
b += f'<line x1="{xa}" y1="{ya}" x2="{xb}" y2="{yb}" stroke="#c0392b" stroke-dasharray="6 4"/>\n'
b += T(xb - 5, ya - 8, "阈值 1：R = 0（无接触点）时的下界", 11.8, "end", fill="#c0392b")
b += f'<circle cx="{xa}" cy="{ya}" r="5" fill="#c0392b"/>\n'
x1_, y1_ = P(1, 0)
b += f'<circle cx="{x1_}" cy="{y1_}" r="5" fill="#27ae60"/>\n'
b += T(x1_, y1_ + 20, "x = 1（R = K）", 11.8, "middle", fill="#27ae60")
b += T(ox, oy + 20, "0", 11.8, "middle")
b += T(P(2, 0)[0], oy + 20, "2", 11.8, "middle")
b += T(ox + 2.6 * sx, oy + 38, "归一化接触率比值 x = R(N) / K_w(N)", 11.8, "end")
b += T(ox - 8, oy - 1.2 * sy - 6, "下界 ψ(x) 与 Î_w(N)", 11.8, "start")
b += T(P(0.05, 0)[0] + 42, P(0, 0.55)[1], "ψ(x) = x ln x − x + 1", 12.8, fill="#2471a3")
b += T(20, 392, "由定理 A，恒有 Î_w(N) ≥ ψ(R/K)。由于 ψ(0) = 1，条件 Î_w(N) < 1 排除了 R(N) = 0。", 11.8, fill="#444")
svg("fig4-phi.svg", Wd, 408, b, y_shift=24)


# ---------- fig5: corridor light-column, height baffle & zipper ----------
b = ""
# Panel (a)
b += '<rect x="18" y="42" width="300" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b += T(28, 60, "(a) 模 W 同余通道的反射对合（对称面积）", 11.5, weight="bold", fill="#222")
ax, ayT, ayB = 60, 80, 186
ayM = (ayT + ayB) / 2
cw, cg = 34, 7
b += f'<line x1="{ax-9}" y1="{ayT}" x2="{ax-9}" y2="{ayB}" stroke="#999" stroke-width="1"/>\n'
b += T(ax - 13, ayT + 4, "160", 10, "end", "#666")
b += T(ax - 13, ayM + 4, "80", 10, "end", "#b7770d", "bold")
b += T(ax - 13, ayB + 4, "0", 10, "end", "#666")
dead_lbl = {0: "2|n", 2: "2|n", 3: "3|n", 4: "2|n"}
for t in range(6):
    cx = ax + t * (cw + cg)
    mx = cx + cw / 2
    if t == 5:
        b += f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#fef5e7" stroke="#d68910" stroke-width="1.8"/>\n'
        sw = cw / 7
        b += f'<rect x="{cx+1}" y="{ayT+1}" width="{sw:.1f}" height="{ayB-ayT-2}" fill="#d5dbdb" fill-opacity="0.7"/>\n'
        b += f'<rect x="{cx+6*sw:.1f}" y="{ayT+1}" width="{sw-1:.1f}" height="{ayB-ayT-2}" fill="#d5dbdb" fill-opacity="0.7"/>\n'
        for k in range(1, 7):
            b += f'<line x1="{cx+k*sw:.1f}" y1="{ayT+1}" x2="{cx+k*sw:.1f}" y2="{ayB-1}" stroke="#d68910" stroke-width="0.7" stroke-dasharray="2 2"/>\n'
        b += T(mx, ayT + 22, "5↔5", 10, "middle", "#9c640c", "bold")
        b += T(mx, ayB - 14, "×5/7", 10, "middle", "#9c640c", "bold")
    elif t == 1:
        b += f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#ffffff" stroke="#999" stroke-width="1"/>\n'
        b += T(mx, ayT + 22, "折→3", 10, "middle", "#555")
        b += T(mx, ayB - 14, "落入死区", 9.0, "middle", "#777")
    else:
        b += f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#eeeeee" stroke="#cccccc" stroke-width="1"/>\n'
        b += T(mx, ayT + 22, "死区", 9.5, "middle", "#888")
        b += T(mx, ayB - 14, dead_lbl[t], 9.5, "middle", "#888")
    b += T(mx, ayB + 13, str(t), 10, "middle", "#222" if t == 5 else "#666", "bold" if t == 5 else "normal")
b += f'<line x1="{ax-9}" y1="{ayM}" x2="{ax+6*cw+5*cg+4}" y2="{ayM}" stroke="#d68910" stroke-width="1.3" stroke-dasharray="5 3"/>\n'
b += T(180, 211, "t mod 6（仅 t=5 自反；再按模 7 筛去 2/7）", 10, "middle", "#555")

# Panel (b)
b += '<rect x="330" y="42" width="332" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b += T(340, 60, "(b) 通道 t = 5 内部：越过 49 = 7² 后奇偶混杂", 11.2, weight="bold", fill="#222")
b += '<rect x="344" y="70" width="304" height="20" rx="4" fill="#e5e7e9" stroke="#bbbbbb" stroke-width="1"/>\n'
b += T(496, 84, "模 W 余数投影（筛法视角）：同通道内不区分 λ = ±1", 9.6, "middle", "#444")
txL, txR, ty, th = 344, 648, 118, 46
b += f'<rect x="{txL}" y="{ty}" width="{txR-txL}" height="{th}" rx="8" fill="#fef5e7" stroke="#d68910" stroke-width="1.5"/>\n'


def mapX(n):
    return 356 + (n / 160) * 280


x49 = mapX(49)
b += f'<line x1="{x49:.1f}" y1="{ty-8}" x2="{x49:.1f}" y2="{ty+th+10}" stroke="#333" stroke-width="1.4" stroke-dasharray="4 3"/>\n'
b += T(x49, ty + th + 23, "阈值 49 = 7²", 10, "middle", "#222", "bold")
pts_t5 = [n for n in range(1, 160) if math.gcd(n, 160) == 1 and n % 6 == 5]
for i, n in enumerate(pts_t5):
    cx = mapX(n)
    cy = ty + th / 2 + (-7 if i % 2 == 0 else 7)
    pr = isprime(n)
    col = "#c0392b" if pr else "#2471a3"
    r = 5.2 if pr else 6.4
    b += f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r}" fill="{col}" stroke="white" stroke-width="1"/>\n'
    if not pr:
        lbl = {77: "77=7×11", 119: "119", 143: "143"}[n]
        lx = cx if n == 77 else (cx - 4 if n == 119 else cx + 4)
        b += f'<line x1="{cx:.1f}" y1="{cy-r:.1f}" x2="{cx:.1f}" y2="{ty-2}" stroke="#2471a3" stroke-width="0.8" stroke-dasharray="2 2"/>\n'
        b += T(lx, ty - 5, lbl, 9.5, "middle", "#2471a3", "bold")
b += T(388, 209, "< 49 均为素数", 10.2, "middle", "#c0392b")
b += T(554, 209, "≥ 49 奇偶并存（17 素 / 3 合）", 10.2, "middle", "#2471a3")

# Panel (c)
b += '<rect x="18" y="230" width="644" height="202" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b += T(28, 250, "(c) 沿 N/2 = 80 对折：真实素数分布（左）与反相关错位构型（右）", 11.5, weight="bold", fill="#222")
b += '<line x1="340" y1="262" x2="340" y2="422" stroke="#d5dbdb" stroke-width="1.2" stroke-dasharray="4 3"/>\n'

real_pairs = [(n, 160 - n, isprime(n), isprime(160 - n)) for n in pts_t5 if n < 80]
zip_pairs = [(i % 2 == 0, i % 2 == 1) for i in range(10)]


def draw_fold(x_start, step, pairs, title, tcol, sub, is_zip):
    xc = x_start + 4.5 * step
    b_loc = T(xc, 272, title, 10.4, "middle", tcol, "bold")
    yT, yM, yB = 302, 338, 374
    bx = x_start - 16
    bw = 9 * step + 32
    b_loc += f'<rect x="{bx}" y="{yT-14}" width="{bw}" height="28" rx="6" fill="#fef5e7" stroke="#e6cfa3" stroke-width="1"/>\n'
    b_loc += f'<rect x="{bx}" y="{yB-14}" width="{bw}" height="28" rx="6" fill="#fef5e7" stroke="#e6cfa3" stroke-width="1"/>\n'
    b_loc += f'<line x1="{bx-4}" y1="{yM}" x2="{bx+bw+4}" y2="{yM}" stroke="#d68910" stroke-width="1.2" stroke-dasharray="5 3"/>\n'
    for i, item in enumerate(pairs):
        cx = x_start + i * step
        if not is_zip:
            na, nb, pa, pb = item
        else:
            pa, pb = item
        rr = pa and pb
        if rr:
            b_loc += f'<line x1="{cx}" y1="{yT+8}" x2="{cx}" y2="{yB-8}" stroke="#27ae60" stroke-width="3"/>\n'
            b_loc += f'<circle cx="{cx}" cy="{yM}" r="6" fill="#27ae60"/>\n'
            b_loc += T(cx, yM + 3.5, "✓", 9, "middle", "white", "bold")
        else:
            b_loc += f'<line x1="{cx}" y1="{yT+8}" x2="{cx}" y2="{yB-8}" stroke="#999" stroke-width="1.1" stroke-dasharray="3 2"/>\n'
            sc = "#c0392b" if is_zip else "#888"
            b_loc += f'<circle cx="{cx}" cy="{yM}" r="6" fill="white" stroke="{sc}" stroke-width="1.1"/>\n'
            b_loc += T(cx, yM + 3.2, "×", 9, "middle", sc, "bold")
        b_loc += f'<circle cx="{cx}" cy="{yT}" r="6.8" fill="{"#c0392b" if pb else "#2471a3"}" stroke="white" stroke-width="1.1"/>\n'
        b_loc += f'<circle cx="{cx}" cy="{yB}" r="6.8" fill="{"#c0392b" if pa else "#2471a3"}" stroke="white" stroke-width="1.1"/>\n'
        if not is_zip:
            b_loc += T(cx, yT - 17, str(nb), 8.8, "middle", "#222" if pb else "#2471a3", "normal" if pb else "bold")
            b_loc += T(cx, yB + 25, str(na), 8.8, "middle", "#222" if pa else "#2471a3", "normal" if pa else "bold")
        else:
            b_loc += T(cx, yT - 17, "素" if pb else "合", 8.8, "middle", "#c0392b" if pb else "#2471a3")
            b_loc += T(cx, yB + 25, "素" if pa else "合", 8.8, "middle", "#c0392b" if pa else "#2471a3")
    b_loc += T(xc, 419, sub, 9.6, "middle", "#555")
    return b_loc


b += draw_fold(58, 27, real_pairs, "真实素数：7 对接触（Î ≈ 0）", "#27ae60", "绿线为接触对（11+149, 23+137, …, 71+89）", False)
b += draw_fold(380, 27, zip_pairs, "反相关错位：单侧边际相同，接触 = 0（Î ≥ 1）", "#c0392b", "单侧边际计数与左图同构，纯余数筛法无法区分", True)
b += T(20, 452, "注：局部同余仅确定 (a) 中的通道面积；单侧边际统计无法区分 (c) 的左右两种联合耦合。", 12, fill="#444")
b += T(20, 472, "熵公设通过直接约束镜像联合分布，从而排除右图所示的反相关错位（拉链）构型。", 12, fill="#444")
svg("fig5-zipper.svg", 680, 484, b, y_shift=30)


# ---------- fig6: three-step weakening & 4D relaxation directions ----------
b = "<defs>\n"
for mid, col in [("ag", "#27ae60"), ("ar", "#c0392b"), ("am", "#7f8c8d")]:
    b += f'<marker id="{mid}" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse"><path d="M 0 1 L 10 5 L 0 9 z" fill="{col}"/></marker>\n'
b += "</defs>\n"

b += '<rect x="18" y="42" width="302" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b += T(30, 62, "(a) 三步极小化：逐步剥离非必要约束", 11.2, weight="bold", fill="#2c3e50")

px0, py0, pw, ph = 54, 186, 246, 98
xmax, ymax = 3.15, 3.0
sx = lambda x: px0 + (x / xmax) * pw
sy = lambda y: py0 - (y / ymax) * ph


def psi_f(x):
    return 1.0 if x <= 0 else x * math.log(x) - x + 1.0


b += f'<rect x="{sx(1):.1f}" y="{sy(ymax):.1f}" width="{sx(xmax)-sx(1):.1f}" height="{sy(0)-sy(ymax):.1f}" fill="#fdf2e9"/>\n'
b += T(sx(2.08), sy(ymax) - 6, "步骤 1：a ≥ b 时亏损归零", 8.5, "middle", "#d35400", "bold")
b += f'<line x1="{px0}" y1="{py0}" x2="{px0+pw+6}" y2="{py0}" stroke="#666" stroke-width="1.1"/>\n'
b += f'<line x1="{px0}" y1="{py0}" x2="{px0}" y2="{sy(ymax)-4}" stroke="#666" stroke-width="1.1"/>\n'
b += f'<line x1="{px0}" y1="{sy(1):.1f}" x2="{px0+pw+4}" y2="{sy(1):.1f}" stroke="#c0392b" stroke-width="1.2" stroke-dasharray="4 3"/>\n'
b += T(px0 - 5, sy(1) + 3.5, "1", 9.5, "end", "#c0392b", "bold")
b += T(px0 - 5, sy(0) + 3.5, "0", 9.5, "end", "#555")
b += T(px0 - 5, sy(2) + 3.5, "2", 9.2, "end", "#555")
for tk, lbl in [(0, "0"), (1, "1"), (2, "2"), (2.718, "e")]:
    b += f'<line x1="{sx(tk):.1f}" y1="{py0}" x2="{sx(tk):.1f}" y2="{py0+3}" stroke="#666"/>\n'
    b += T(sx(tk), py0 + 13, lbl, 8.8, "middle", "#555")
b += T(sx(1.58), py0 + 24, "x = R / K", 8.8, "middle", "#555")
pts_r = " ".join(f"{sx(1+(xmax-1)*i/40):.1f},{sy(min(ymax,psi_f(1+(xmax-1)*i/40))):.1f}" for i in range(41))
b += f'<polyline points="{pts_r}" fill="none" stroke="#d35400" stroke-width="1.6" stroke-dasharray="4 2.5"/>\n'
pts_m = " ".join(f"{sx(i/30):.1f},{sy(psi_f(i/30)):.1f}" for i in range(31)) + f" {sx(xmax):.1f},{sy(0):.1f}"
b += f'<polyline points="{pts_m}" fill="none" stroke="#27ae60" stroke-width="2.4"/>\n'
b += T(sx(0.45), sy(0.55), "ψ⁻(x)", 9, "start", "#27ae60", "bold")
b += f'<line x1="{sx(2):.1f}" y1="{sy(2.77):.1f}" x2="{sx(2):.1f}" y2="{sy(0.1):.1f}" stroke="#27ae60" stroke-width="1.2" stroke-dasharray="2.5 2" marker-end="url(#ag)"/>\n'
b += f'<circle cx="{sx(2):.1f}" cy="{sy(2.77):.1f}" r="3.6" fill="#d35400" stroke="white" stroke-width="0.9"/>\n'
b += f'<circle cx="{sx(2):.1f}" cy="{sy(0):.1f}" r="3.6" fill="#27ae60" stroke="white" stroke-width="0.9"/>\n'
b += T(sx(1.92), sy(2.65), "N=10: 2.77→0", 8.4, "end", "#d35400", "bold")
b += f'<circle cx="{sx(0):.1f}" cy="{sy(1):.1f}" r="4" fill="#c0392b" stroke="white" stroke-width="1"/>\n'
b += T(sx(0.08), sy(1.22), "R=0 ⇒ 1", 8.5, "start", "#c0392b", "bold")

b += T(30, 226, "步骤 2（退回 w = 1，对 N ≥ 3 自动有 K₁ > 0）：", 8.7, weight="bold", fill="#2c3e50")
bx, by, bw, bh = 30, 234, 276, 17
b += f'<rect x="{bx}" y="{by}" width="{bw}" height="{bh}" rx="3" fill="#edf1f5" stroke="#bcc5ce" stroke-width="0.9"/>\n'
w_c2 = bw * 0.0657
w_chi = bw * (1 / 7)
b += f'<rect x="{bx}" y="{by}" width="{w_c2:.1f}" height="{bh}" rx="3" fill="#27ae60"/>\n'
b += f'<rect x="{bx+w_c2:.1f}" y="{by}" width="{w_chi-w_c2:.1f}" height="{bh}" fill="#d6e4f0" stroke="#2471a3" stroke-width="0.9" stroke-dasharray="2.5 1.5"/>\n'
b += f'<line x1="{bx+bw}" y1="{by-2}" x2="{bx+bw}" y2="{by+bh+2}" stroke="#c0392b" stroke-width="1.8"/>\n'
b += T(bx + w_chi + 5, by + 12, "6.6%（χ² 上界 < 1/7）", 8.3, "start", "#2471a3", "bold")
b += T(bx + bw - 5, by + 12, "余量 > 85%", 8.3, "end", "#555")
b += T(bx, by + 29, "未分片奇素数亏损 ψ(C₂) ≈ 0.066", 8.1, "start", "#555")
b += T(bx + bw, by + 29, "阈值 1.0", 8.1, "end", "#c0392b", "bold")

b += T(30, 282, "步骤 3（极小等价链，Lean 4 已证）：", 8.7, weight="bold", fill="#2c3e50")
b += '<rect x="30" y="290" width="276" height="32" rx="5" fill="#eafaf1" stroke="#27ae60" stroke-width="1.2"/>\n'
b += T(168, 310, "Î₁ < 1  ⇒  Î₁⁻ < 1  ⇒  ψ⁻(R/K₁) < 1  ⟺  r*(N) > 0", 9.1, "middle", "#1e8449", "bold")

b += '<rect x="334" y="42" width="328" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b += T(346, 62, "(b) 以公设为原点的四个放宽方向与反例", 11.2, weight="bold", fill="#2c3e50")
cx, cy = 498, 196
b += f'<line x1="{cx}" y1="{cy-26}" x2="{cx}" y2="117" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b += f'<line x1="{cx}" y1="{cy+26}" x2="{cx}" y2="274" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b += f'<line x1="{cx+58}" y1="{cy}" x2="574" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b += f'<line x1="{cx-58}" y1="{cy}" x2="422" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b += f'<rect x="{cx-58}" y="{cy-25}" width="116" height="50" rx="7" fill="#fdedec" stroke="#c0392b" stroke-width="1.8"/>\n'
b += T(cx, cy - 4, "原点：熵公设/极小核", 9.0, "middle", "#c0392b", "bold")
b += T(cx, cy + 13, "逐点 N · 真素数 · 镜像", 8.0, "middle", "#444")

b += f'<rect x="{cx-124}" y="76" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b += T(cx, 92, "方向一：平均化或增加自由变量", 8.9, "middle", "#1e8449", "bold")
b += T(cx, 107, "三素数 · 几乎所有 N · Tao(2016) · Green–Tao", 8.1, "middle", "#555")

b += f'<rect x="{cx-124}" y="276" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b += T(cx, 292, "方向三：仅控制单侧边际分布", 9.0, "middle", "#1e8449", "bold")
b += T(cx, 307, "SW → BV(θ=½) → GRH(显式) → EH(θ=1)", 8.1, "middle", "#555")

b += '<rect x="576" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b += T(614, 173, "方向二：", 8.5, "middle", "#1e8449", "bold")
b += T(614, 186, "放宽目标", 8.5, "middle", "#1e8449", "bold")
b += T(614, 203, "陈氏 1+2", 8, "middle", "#444")
b += T(614, 215, "筛法上界", 8, "middle", "#555")
b += T(614, 227, "函数 λ", 8, "middle", "#555")

b += '<rect x="344" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b += T(382, 173, "方向四：", 8.5, "middle", "#1e8449", "bold")
b += T(382, 186, "更换空间", 8.5, "middle", "#1e8449", "bold")
b += T(382, 203, "F_q[t] 高次", 7.8, "middle", "#444")
b += T(382, 215, "x²+y⁴ 等", 7.9, "middle", "#555")
b += T(382, 227, "双线性估计", 7.8, "middle", "#2471a3", "bold")


def pill(x, y, w, txt_s, col, bg):
    return (
        f'<rect x="{x}" y="{y}" width="{w}" height="19" rx="9.5" fill="{bg}" stroke="{col}" stroke-width="1"/>\n'
        + T(x + w / 2, y + 12.8, txt_s, 7.8, "middle", col, "bold")
    )


b += pill(cx + 10, 127, 94, "反例 B.1 稀疏删除", "#d35400", "#fdf2e9")
b += pill(524, 246, 122, "反例 B.3/B.4 伪权重", "#c0392b", "#fdedec")
b += pill(344, 246, 98, "反例 B.2 低次 t²+t", "#2471a3", "#eaf2f8")
b += T(20, 356, "注：(a) 剥离上界与余数分片后，极小核与哥德巴赫逐点等价；", 12, fill="#444")
b += T(20, 376, "(b) 方向一受限于反例 B.1，方向二、三受限于 B.3–B.4；突破奇偶障碍需引入双线性结构。", 12, fill="#444")
svg("fig6-slim-compass.svg", 680, 388, b, y_shift=30)


# ---------- fig7: two axes (averaging freedom x colour tolerance) ----------
Wd, Ht = 700, 464
ox, oy = 110, 374
b = '<defs><marker id="ax7" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M 0 1 L 10 5 L 0 9 z" fill="#333"/></marker></defs>\n'
b += f'<line x1="{ox}" y1="{oy}" x2="{Wd-30}" y2="{oy}" stroke="#333" stroke-width="1.5" marker-end="url(#ax7)"/>\n'
b += f'<line x1="{ox}" y1="{oy}" x2="{ox}" y2="54" stroke="#333" stroke-width="1.5" marker-end="url(#ax7)"/>\n'
b += T((ox + Wd - 30) / 2, oy + 36, "横轴：可供平均的自由度（方向一，共享 Parseval / 熵预算）→", 12.5, "middle")
b += f'<text x="40" y="{(oy+54)/2}" font-size="12.5" text-anchor="middle" fill="#222" transform="rotate(-90 40 {(oy+54)/2})">纵轴：奇偶性容忍度（方向二，“1 + a”型松弛）→</text>\n'


def box(x, y, w, h, title, sub, fill, stroke):
    s = f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="7" fill="{fill}" stroke="{stroke}" stroke-width="1.5"/>\n'
    s += T(x + w / 2, y + h / 2 - 3, title, 12.5, "middle", weight="bold")
    s += T(x + w / 2, y + h / 2 + 15, sub, 10.6, "middle", fill="#444")
    return s


b += box(ox + 8, oy - 62, 152, 54, "二元哥德巴赫", "零松弛原点（未解）", "#fdecea", "#c0392b")
b += box(ox + 180, oy - 62, 122, 54, "Linnik 型", "p + q + K 个 2 的幂", "#e8f6f3", "#16a085")
b += box(ox + 317, oy - 62, 125, 54, "几乎所有 N", "均值估计 · MRT", "#e8f6f3", "#16a085")
b += box(ox + 457, oy - 62, 113, 54, "三素数定理", "附加自由变量 r", "#e8f6f3", "#16a085")
b += box(ox + 8, oy - 150, 198, 54, "1 + 1.70 / 1 + 1.9（预印本）", "另一项允许 rq，r ≤ q^(a−1)", "#fef5e7", "#d68910")
b += box(ox + 8, oy - 236, 198, 54, "1 + 1.99681（GRH 下）", "未发表手稿，未经同行评审", "#fef5e7", "#d68910")
b += box(ox + 8, oy - 316, 198, 54, "陈景润 1 + 2", "素数或至多两素数之积", "#fef5e7", "#d68910")
b += T(ox + 252, oy - 202, "现有无条件与条件性结果均至少沿一轴松弛；", 11.8, fill="#555")
b += T(ox + 252, oy - 182, "非平均且能区分 Liouville 奇偶性的双点估计，", 11.8, fill="#555")
b += T(ox + 252, oy - 162, "正是熵公设所直接假设的分析输入。", 11.8, fill="#555")
b += T(20, Ht - 12, "注：纵轴上 a 愈接近 1 则另一项的素因子愈悬殊（a = 1 退化为二元哥德巴赫）；但只要 a > 1，依然允许 λ = +1 的半素数。", 10.6, fill="#555")
svg("fig7-two-axes.svg", Wd, Ht, b, y_shift=38)


# ---------- fig0: overview (postulate tree + coordinate system) ----------
Wd, Ht = 780, 426
b = '<defs><marker id="a0" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M 0 1 L 10 5 L 0 9 z" fill="#555"/></marker></defs>\n'


def bx0(x, y, w, h, l1, l2, fill, stroke, s1=11.2, s2=9.3, c1="#222"):
    s = f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="6" fill="{fill}" stroke="{stroke}" stroke-width="1.4"/>\n'
    if l2:
        s += T(x + w / 2, y + h / 2 - 3, l1, s1, "middle", c1, "bold") + T(x + w / 2, y + h / 2 + 12, l2, s2, "middle", "#444")
    else:
        s += T(x + w / 2, y + h / 2 + 4, l1, s1, "middle", c1, "bold")
    return s


def ar(x1, y1, x2, y2, dash=False):
    d = ' stroke-dasharray="4 3"' if dash else ""
    return f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="#555" stroke-width="1.3"{d} marker-end="url(#a0)"/>\n'


b += '<rect x="14" y="42" width="410" height="372" rx="7" fill="#fafbfc" stroke="#d5dbe0"/>\n'
b += T(26, 62, "(a) 公设树：哥德巴赫作为加乘耦合公设的派生推论", 11.2, weight="bold", fill="#2c3e50")
b += bx0(44, 74, 350, 44, "根：一般加乘耦合公设族 {P_L}", "平移与镜像在同余修正之外不传递乘法信息", "#fef9e7", "#b7950b")
b += T(410, 132, "Π₃ 模式", 9.3, "end", "#7d6608")
xs = [30, 128, 226, 324]
labs = [
    ("熵公设 E", "镜像 n ↔ N−n"),
    ("孪生素数", "(n, n+2)"),
    ("k 元组", "(n+h₁,…,n+h_k)"),
    ("Bateman–Horn", "多项式 / Ulam"),
]
for i, (x, (l1, l2)) in enumerate(zip(xs, labs)):
    hl = i == 0
    b += ar(219, 118, x + 44, 146)
    b += bx0(x, 148, 88, 42, l1, l2, "#fdedec" if hl else "#fff", "#c0392b" if hl else "#999", 10.3, 8.2, "#c0392b" if hl else "#222")
b += T(410, 228, "各分支均为 Π₃；定理 A*（Lean 4 已证）普遍适用", 9.1, "end", fill="#555")
b += bx0(30, 250, 140, 40, "定理 B", "Hardy–Littlewood 公式", "#fff", "#999", 10.3, 8.5)
b += ar(74, 190, 90, 248)
b += bx0(190, 250, 150, 40, "命题 E：三步极小化", "ψ⁻(R/K₁) < 1 ⇔ r*(N) > 0", "#fff", "#999", 10.3, 8.5)
b += ar(74, 190, 250, 248)
b += bx0(190, 328, 150, 44, "叶：哥德巴赫猜想", "Π₁ 陈述", "#fdecea", "#c0392b", 11.2, 9.2, "#c0392b")
b += ar(265, 290, 265, 326)
b += bx0(30, 328, 140, 44, "HL-AP（猜想）", "命题 D：⇒ 熵公设 E", "#f4f6f6", "#999", 10.3, 8.5)
b += ar(100, 328, 60, 192, True)
b += T(26, 400, "定理 A：E′ ⇒ 充分大偶数表为两素数之和（不依赖素性假设）", 9.2, fill="#555")

X0 = 440
b += f'<rect x="{X0}" y="42" width="326" height="372" rx="7" fill="#fafbfc" stroke="#d5dbe0"/>\n'
b += T(X0 + 12, 62, "(b) 放宽坐标系：既有结果各松弛一个维度", 11.2, weight="bold", fill="#2c3e50")
cx, cy = X0 + 163, 232
b += bx0(cx - 62, cy - 26, 124, 52, "原点：熵公设", "逐点 N · 真素数 · 镜像", "#fdedec", "#c0392b", 10.8, 8.6, "#c0392b")
b += ar(cx, cy - 26, cx, 138)
b += ar(cx, cy + 26, cx, 322)
b += ar(cx + 62, cy, X0 + 254, cy)
b += ar(cx - 62, cy, X0 + 72, cy)
b += bx0(cx - 120, 82, 240, 54, "方向一：平均化 / 增加自由变量", "几乎所有 N · 三素数 · Tao(2016)", "#fff", "#27ae60", 10.2, 8.6, "#1e8449")
b += bx0(cx - 120, 322, 240, 52, "方向三：仅控制单侧边际分布", "SW → BV → GRH → EH", "#fff", "#27ae60", 10.2, 8.6, "#1e8449")
b += bx0(X0 + 256, cy - 34, 64, 68, "方向二", "", "#fff", "#27ae60", 9.8, 8, "#1e8449")
b += T(X0 + 288, cy + 14, "陈氏 1+2", 8.1, "middle", "#444")
b += bx0(X0 + 6, cy - 34, 64, 68, "方向四", "", "#fff", "#27ae60", 9.8, 8, "#1e8449")
b += T(X0 + 38, cy + 14, "函数域等", 8.1, "middle", "#444")
b += T(X0 + 163, 394, "反例边界：稀疏删除排除方向一；", 9.1, "middle", "#555")
b += T(X0 + 163, 408, "Selberg 伪权重排除方向二、三；t²+t 排除低次函数域", 9.1, "middle", "#555")
svg("fig0-overview.svg", Wd, Ht, b, y_shift=30)

print("All 8 figures regenerated cleanly.")
