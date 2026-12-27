"""把 extremely-stupid-proof.md 转成 Typst 源文件（一次性转换工具）。

用法：python3 paper/md2typ.py paper/extremely-stupid-proof.md paper/extremely-stupid-proof.typ
行间公式按 DM 表逐条手工翻译成 Typst 语法；新增行间公式时需要在 DM 表里补一条。
"""
import re, sys

src, dst = sys.argv[1], sys.argv[2]
lines = open(src).read().split('\n')

# display math: markdown signature -> typst math
DM = [
    (r'\Bigl|\int_{\text{小弧}}', r'abs(integral_("小弧") S(alpha)^3 e^(-2 pi i N alpha) dif alpha) <= max_("小弧") abs(S(alpha)) dot integral_0^1 abs(S(alpha))^2 dif alpha .'),
    (r'r(N) \approx', r'r(N) approx frak(S)(N) N/(ln N)^2,'),
    (r'\mathfrak{S}(N) = \prod_{p \nmid N}', r'frak(S)(N) = product_(p divides.not N) (1 - 1/(p-1)^2) product_(p divides N) p/(p-1).'),
    (r'\hat I_w(N) \approx', r'hat(I)_w (N) approx (1-rho_w)^2/(2(1-macron(p))^2) + "有接触可能的片数"/(2 r^* (N)),'),
    (r'\psi(x) = x\ln x - x + 1 .', r'psi(x) = x ln x - x + 1 .'),
    (r'\hat I_w(N) \;\ge\;', r'hat(I)_w (N) >= psi((R(N))/(K_w (N))).'),
    (r'r(N) = (1+o(1))', r'r(N) = (1+o(1)) frak(S)(N) N/(ln N)^2 .'),
    (r'\psi\!\Bigl(\frac{R}{K}\Bigr) \;\le\;', r'psi(R/K) <= 1/K sum_t P(t) b_t psi(a_t/b_t) <= hat(I)_w (N) <= 1/K sum_t P(t) (a_t-b_t)^2/(b_t (1-p_t)(1-q_t)),'),
    (r'\#\{n \le N-1', r'\#\{n <= N-1 : n equiv t space (op("mod") q), n "与" N-n "都是素数"\} \ = (1+o(1)) N/(q (ln N)^2) product_(p divides q) (p/(p-1))^2 product_(p divides.not q) beta_p (N),'),
    (r'\text{HL-AP（猜想）}', None),  # handled as centered text
    (r'\psi(x) = x\ln x - x + 1 \quad', r'psi(x) = x ln x - x + 1 quad (x >= 0), quad psi(0) = 1.'),
    (r'I = \sum_t P(t)\,D_t', r'I = sum_t P(t) D_t >= sum_(t: b_t > 0) P(t) b_t psi(a_t \/ b_t).'),
    (r'\sum_t \omega_t\,\psi', r'sum_t omega_t psi(a_t \/ b_t) >= psi(sum_t omega_t a_t \/ b_t) = psi(1/K sum_t P(t) a_t) = psi(R \/ K).'),
    (r'K_w(N)\,\varphi(N) =', r'K_w (N) phi(N) = (1+o(1)) frak(S)_w (N) N/(ln N)^2, \ frak(S)_w (N) = product_(p <= w\ p divides.not N) (1 - 1/(p-1)^2) product_(p divides N) p/(p-1),'),
    (r'\chi^2_t = \delta^2', r'chi_t^2 &= delta^2 (1/(p_t q_t) + 1/(p_t (1-q_t)) + 1/((1-p_t) q_t) + 1/((1-p_t)(1-q_t))) \ &= delta^2/(p_t (1-p_t) q_t (1-q_t)) = (a_t-b_t)^2/(b_t (1-p_t)(1-q_t)).'),
    (r'D(P_{\xi\eta\mid\tau}', r'D(P_(xi eta | tau) || Q_(xi | tau) ⊗ Q_(eta | tau) | tau) = I(xi; eta | tau) + D(P_(xi | tau) || Q_(xi | tau) | tau) + D(P_(eta | tau) || Q_(eta | tau) | tau).'),
    (r'\hat I_1(N) < 1 \;\Longrightarrow\;', r'hat(I)_1 (N) < 1 quad ==> quad hat(I)_1^(-) (N) < 1 quad ==> quad psi^(-) ((R(N))/(K_1 (N))) < 1 quad <==> quad r^* (N) > 0 .'),
]
CHAIN = '#align(center)[HL-AP（猜想） $==>$ 熵公设 E $==>$ 二元 Hardy–Littlewood 渐近公式 $==>$ 足够大的偶数的哥德巴赫]'


def dmath(body):
    for sig, ty in DM:
        if body.strip().startswith(sig) or sig in body:
            if ty is None:
                return CHAIN
            return '$ ' + ty + ' $'
    raise SystemExit('no display map for: ' + body[:60])


def inline(t):
    codes = []
    t = re.sub(r'`([^`]+)`', lambda m: codes.append(m.group(1)) or f'\x01{len(codes)-1}\x01', t)
    bolds = []
    t = t.replace('\\*', '\x05')
    t = re.sub(r'\*\*(.+?)\*\*', lambda m: bolds.append(m.group(1)) or f'\x02{len(bolds)-1}\x02', t)
    t = re.sub(r'(?<!\*)\*([^*]+?)\*(?!\*)', lambda m: bolds.append(m.group(1)) or f'\x03{len(bolds)-1}\x03', t)  # *italic*
    t = esc(t)
    t = re.sub(r'\x02(\d+)\x02', lambda m: '#strong[' + esc(bolds[int(m.group(1))]) + '];', t)
    t = re.sub(r'\x03(\d+)\x03', lambda m: '#emph[' + esc(bolds[int(m.group(1))]) + '];', t)
    t = t.replace('\x05', '\\*')
    t = re.sub(r'\x01(\d+)\x01', lambda m: '#raw("' + codes[int(m.group(1))].replace('"', '\\"') + '");', t)
    return t


def esc(t):
    for a, b in [('\\', '\\\\'), ('#', '\\#'), ('$', '\\$'), ('@', '\\@'), ('<', '\\<'), ('>', '\\>'),
                 ('~', '\\~'), ('[', '\\['), (']', '\\]'), ('*', '\\*'), ('//', '/\\/'), ('"', '"')]:
        t = t.replace(a, b)
    # sub/superscripts
    t = re.sub(r'_([A-Za-z0-9∗*\x05]+)', lambda m: '#sub[' + m.group(1) + '];', t)
    for _ in range(3):
        t = re.sub(r'_\{([^{}]*)\}', lambda m: '#sub[' + m.group(1) + '];', t)
        t = re.sub(r'\^\{([^{}]*)\}', lambda m: '#super[' + m.group(1) + '];', t)
    t = re.sub(r'\^([A-Za-z0-9]+)', lambda m: '#super[' + m.group(1) + '];', t)
    t = t.replace('_', '\\_')
    t = t.replace('#sub\\[', '#sub[').replace('#super\\[', '#super[')
    return t


def table(rows):
    cells = [[c.strip() for c in r.strip().strip('|').split('|')] for r in rows]
    head, body = cells[0], cells[2:]
    n = len(head)
    if n == 4 and '代表性结果' in ''.join(head):
        out = ['#block[#set text(size: 9.2pt); #figure(table(columns: (0.95fr, 1.15fr, 2.0fr, 1.2fr), align: left + horizon, stroke: 0.4pt + luma(160), inset: 4.5pt,']
        out.append('  ' + ', '.join('table.header(' + ', '.join('[#strong[' + inline(c) + ']]' for c in head) + ')' for _ in [0]) + ',')
        for r in body:
            out.append('  ' + ', '.join('[' + inline(c) + ']' for c in r) + ',')
        out.append('))]')
        return '\n'.join(out)
    out = [f'#figure(table(columns: {n}, align: left + horizon, stroke: 0.4pt + luma(160), inset: 5pt,']
    out.append('  ' + ', '.join('table.header(' + ', '.join('[#strong[' + inline(c) + ']]' for c in head) + ')' for _ in [0]) + ',')
    for r in body:
        out.append('  ' + ', '.join('[' + inline(c) + ']' for c in r) + ',')
    out.append('))')
    return '\n'.join(out)


def convert(block_lines):
    out = []
    i = 0
    L = block_lines
    while i < len(L):
        ln = L[i]
        s = ln.strip()
        if s.startswith('```'):
            j = i + 1
            while not L[j].strip().startswith('```'):
                j += 1
            out.append('```')
            out.extend(L[i + 1:j])
            out.append('```')
            i = j + 1
            continue
        if s.startswith('>'):
            j = i
            q = []
            while j < len(L) and L[j].strip().startswith('>'):
                q.append(re.sub(r'^\s*> ?', '', L[j]))
                j += 1
            out.append('#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[')
            out.extend(convert(q))
            out.append(']')
            i = j
            continue
        if s.startswith('|') and i + 1 < len(L) and re.match(r'^\s*\|[\s:|-]+\|\s*$', L[i + 1]):
            j = i
            while j < len(L) and L[j].strip().startswith('|'):
                j += 1
            out.append(table(L[i:j]))
            i = j
            continue
        if s == '$$':
            j = i + 1
            body = []
            while L[j].strip() != '$$':
                body.append(L[j])
                j += 1
            out.append(dmath(' '.join(body)))
            i = j + 1
            continue
        m = re.match(r'^(\s*)\$\$(.*)\$\$\s*$', ln)
        if m:
            out.append(m.group(1) + dmath(m.group(2)))
            i += 1
            continue
        m = re.match(r'^!\[([^\]]*)\]\(([^)]+)\)(\{width=([0-9]+%)\})?', s)
        if m:
            out.append(f'#figure(image("{m.group(2)}", width: {m.group(4) or "100%"}))')
            i += 1
            continue
        if s == '---':
            out.append('#line(length: 100%, stroke: 0.4pt + luma(170))')
            i += 1
            continue
        m = re.match(r'^(#{1,4}) (.*)$', ln)
        if m:
            level = len(m.group(1))
            out.append('=' * level + ' ' + inline(m.group(2)))
            i += 1
            continue
        m = re.match(r'^(\s*)(- |\d+\. )(.*)$', ln)
        if m:
            out.append(m.group(1) + m.group(2) + inline(m.group(3)))
            i += 1
            continue
        out.append(inline(ln))
        i += 1
    return out


# split off title block (first 9 lines) and handle manually
body_start = next(k for k, l in enumerate(lines) if l.startswith('### 摘要'))
body = convert(lines[body_start:])

preamble = r'''#set document(title: "An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs", author: "林懿伦")
#set page(paper: "a4", margin: (x: 2.2cm, y: 2.4cm), numbering: "1")
#set text(font: ("New Computer Modern", "Noto Serif CJK SC"), size: 10.5pt, lang: "zh", region: "cn")
#show math.equation: set text(font: ("New Computer Modern Math", "Noto Serif CJK SC"))
#set par(justify: true, leading: 0.8em, first-line-indent: 0em, spacing: 1.1em)
#show heading: set text(font: ("New Computer Modern", "Noto Sans CJK SC"), weight: "bold")
#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 2): set text(size: 12pt)
#show heading.where(level: 3): set text(size: 11pt)
#show heading: it => block(above: 1.4em, below: 0.8em, it)
#show strong: set text(font: ("New Computer Modern", "Noto Sans CJK SC"))
#show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans Mono CJK SC"), size: 9pt)
#show figure: set block(breakable: true)
#show table.cell: set par(justify: false)
#set table(fill: (x, y) => if y == 0 { luma(235) })

#align(center)[
  #text(size: 17pt, weight: "bold")[An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs]
  #v(0.4em)
  #text(size: 14pt, font: ("New Computer Modern", "Noto Sans CJK SC"), weight: "bold")[一个借助多个大语言模型完成的、极其愚蠢的哥德巴赫猜想证明]
  #v(0.3em)
  #text(size: 11pt)[——从一条“熵公设”出发，写给非数学家]
  #v(0.8em)
  #text(size: 11pt)[林懿伦（与 Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini 协作完成）]
  #v(0.2em)
  #text(size: 9.5pt, fill: luma(90))[2026 年 12 月 27 日 · 第二稿]
]
#v(0.6em)
'''
# headings: markdown "##" -> typst "==" ; shift so "##" is level 1
fixed = []
for l in body:
    m = re.match(r'^(=+) ', l)
    if m and not l.startswith('==='[:0] + '#'):
        lv = len(m.group(1))
        l = '=' * max(1, lv - 1) + l[lv:]
    fixed.append(l)
open(dst, 'w').write(preamble + '\n'.join(fixed) + '\n')
print('written', dst)
