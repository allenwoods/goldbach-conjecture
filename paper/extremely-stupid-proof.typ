#set document(title: "An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs", author: "林懿伦")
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
  #text(size: 9.5pt, fill: luma(90))[2026 年 12 月 26 日 · 初稿]
]
#v(0.6em)
== 摘要

哥德巴赫猜想说：每个大于 2 的偶数都是两个素数之和。本文不证明这个猜想，而是证明一个“如果……那么……”：

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[如果];整数满足下面这条“熵公设”，#strong[那么];每个足够大的偶数都是两个素数之和；而且两素数表示法的个数正好符合 Hardy 与 Littlewood 在 1923 年猜测的公式。
]

熵公设的大意是：把整数想成一个空间，偶数 N 在里面立起一面镜子（把 n 映到 N − n）。镜子这边的点是不是素数，能告诉你多少镜子那边的点是不是素数？其中一部分信息来自“局部结构”（各个余数），这部分可以直接算出来。公设说：#strong[除掉局部结构之后，剩下的信息量随着 N 变大趋于 0。]; 这就是作者提出的“整数的熵定义”：整数集可以被定义为“下一个数增加的广义熵信息量趋于 0”的那个结构。

从公设到结论的推导很短，只用到信息论里三条基本不等式，每一步都是严格的。正因为这么短，它才“极其愚蠢”：全部难度都被装进了公设里。本文把这件事说清楚：公设和 Hardy–Littlewood 猜想（在余数类上的形式）基本一样强，比哥德巴赫猜想本身强得多；它像欧几里得的平行公设一样被当作先验定义：对我们通常所说的标准整数，它只能是真的或假的，不能“选择”；但在更广义的“整数世界”（皮亚诺算术的非标准模型）这一层，如果哥德巴赫猜想独立于皮亚诺算术，满足和不满足它的整数世界都存在，这时公设确实像平行公设一样，是在挑选一族整数世界。和已有工作相比（第 9.6 节），公设的核心就是 Hardy–Littlewood 与 Pólya 的独立性启发式，信息论的写法是新的包装。

文中每一个说法都标了来源性质：

- 【定理】已经发表的结果，文献已核实；
- 【本文证明】本文给出完整证明（在附录 A）；
- 【构造】今天讨论中提出的构造、类比或重新讲法，不是新定理；
- 【公设】本文假设、不证明的东西；
- 【猜想】数学界普遍相信、但没有证明的东西；
- 【启发式】凭数值或直觉的估计，不是证明。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 0. 先说结论：证明了什么，没证明什么

#figure(table(columns: 2, align: left + horizon, stroke: 0.4pt + luma(160), inset: 5pt,
  table.header([#strong[命题]], [#strong[状态]]),
  [哥德巴赫猜想本身], [#strong[没有证明];],
  [熵公设 ⇒ 每个足够大的偶数都是两个素数之和（定理 A）], [【本文证明】完全严格，对任何集合都成立；已用 Lean 4 + Mathlib 检查通过（附录 B）],
  [熵公设 ⇒ Hardy–Littlewood 渐近公式（定理 B）], [【本文证明】严格，另外用到已知定理 Siegel–Walfisz；Lean 检查了除引理 K 以外的全部推导],
  [有效版熵公设 + 已有的计算机验证 ⇒ 完整的哥德巴赫猜想], [【本文证明】],
  [熵公设本身], [【公设】],
  [熵公设大约等价于“Hardy–Littlewood 公式在各余数类上以均方意义成立”（命题 C、D）], [【本文证明】夹逼不等式；反方向依赖一个公认的【猜想】],
  [用真实素数算出来，剩余信息量确实很小（第 5.4 节的表）], [数值事实，只到 N = 3×10⁷ 左右],
  [圆的覆盖塔、镜子、接触面这些空间图像], [【定理】部分是标准数学的重新讲法，【构造】部分是讨论中提出的],
))

#strong[一句话说“愚蠢”在哪：]; 推导只有三行，真正难的“奇偶障碍”不是被跨过去的，而是被公设直接假设掉的。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 1. 问题本身

== 1.1 猜想说什么

4 = 2 + 2，6 = 3 + 3，8 = 3 + 5，10 = 3 + 7 = 5 + 5，……哥德巴赫在 1742 年猜测：每个大于 2 的偶数都能写成两个素数之和。

== 1.2 已经知道什么【定理】

- #strong[三个素数的版本已经解决。]; Vinogradov（1937）证明足够大的奇数都是三个素数之和；Helfgott（2013 年起的一系列预印本）把“足够大”推到了全部：每个大于 5 的奇数都是三个素数之和。
- #strong[陈景润（1973）：]; 足够大的偶数都能写成“一个素数 + 一个最多两个素数的乘积”，俗称“1 + 2”。
- #strong[例外很少：]; Montgomery 与 Vaughan（1975）证明，不能写成两素数之和的偶数（如果有的话）非常稀少。
- #strong[计算机验证：]; Oliveira e Silva、Herzog、Pardi（2014）验证了 4×10¹⁸ 以内的偶数都成立。
- #strong[在广义黎曼猜想（GRH）下：]; Hardy 与 Littlewood（1924）已经指出，几乎所有偶数都成立，但“每一个都成立”仍然推不出来。

== 1.3 一个预测公式【猜想】

Hardy 与 Littlewood（1923）猜测，偶数 N 写成两素数之和的方法数（有序计数）大约是

$ r(N) approx frak(S)(N) N/(ln N)^2, $

其中 𝔖(N) 叫#strong[奇异级数];，是一个只依赖 N 的素因子的修正系数：

$ frak(S)(N) = product_(p divides.not N) (1 - 1/(p-1)^2) product_(p divides N) p/(p-1). $

它的直观意思下面第 3 节会用图来讲。现在只需要知道：它总是大于 1.32，所以 r(N) 会随 N 增长到无穷。如果这个公式（带足够小的误差）成立，哥德巴赫猜想就对足够大的 N 成立。本文的定理 B 说：熵公设推出这个公式。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 2. 第一幅图：把整数想成一个空间

#figure(image("figures/fig1-tower.svg", width: 100%))

== 2.1 图像

今天讨论的出发点是作者的一个想法：#strong[不要先假设“整数”和“素数”，而是先有一个空间，让整数和素数作为空间的性质冒出来。];

图 1 是这样一个构造：

1. 底层是一个圆。它只是一个形状，不需要任何数。
2. 往上，把另一个圆“绕 2 圈”盖在它上面，或者“绕 3 圈”盖上去，等等。这样的“盖法”叫#strong[覆盖];。
3. 覆盖可以叠起来：先绕 2 圈、再绕 3 圈，等于绕 6 圈。
4. 有些覆盖不能拆成两个更小覆盖的叠加，比如“绕 2 圈”“绕 3 圈”“绕 5 圈”；有些能，比如“绕 6 圈 = 绕 2 圈后再绕 3 圈”。
5. 把所有覆盖一层层叠成一座无限高的塔，取极限，得到一个叫#strong[螺线管];的空间：沿着一个方向是连续的线，横着切开是像尘埃一样无限分叉的点。

然后我们“读”这个空间：

#figure(table(columns: 2, align: left + horizon, stroke: 0.4pt + luma(160), inset: 5pt,
  table.header([#strong[空间里的东西]], [#strong[对应的算术]]),
  [一条路绕圆的圈数], [整数],
  [两段路首尾相接（平移）], [加法],
  [两个覆盖叠起来（伸缩）], [乘法],
  [不能再拆的覆盖], [素数],
  [你在第 n 层覆盖的哪一片上], [除以 n 的余数],
  [在每一层都落在“起点那一片”], [被所有数整除的性质（“余 0”）],
))

== 2.2 精确说法

【定理】这些都是标准数学。圆的有限连通覆盖与正整数一一对应（绕 n 圈对应 n），叠加对应乘法，不可再拆的覆盖正好对应素数；所有覆盖取逆极限得到的螺线管，同构于有理数的阿代尔类空间 𝔸\_ℚ / ℚ ≅ (ℝ × Ẑ)/ℤ，其中 ℝ 是“连续方向”，Ẑ（所有相容余数的集合）是“分叉方向”。这个空间是 Tate 的学位论文（1950 年完成，1967 年发表）以来数论的标准舞台。

【构造】在这个舞台上，哥德巴赫猜想可以这样说：偶数 N 给出一面镜子 x ↦ N − x（这是“平移”那一族运动的产物），素数是“伸缩”那一族运动里不可再拆的部分。哥德巴赫问的是：#strong[镜子和素数这两种结构是否相容];，也就是镜子的某个位置上，镜子两边同时是素数。

【定理】讨论中提到的“对称破缺”也有字面上的例子：Bost 与 Connes（1995）构造的量子统计系统在温度 β = 1 处有相变，低温下对称性自发破缺，算术结构在破缺之后才显现。想要不预先用到素数就造出这个舞台的工作，有 Connes 与 Consani 的“算术位点”（2014）和 Borger 用 λ-环理解“一元域”的方案（2009）。本文只用这个舞台来讲图像，不依赖这些工作的任何结论。

== 2.3 一个要诚实说的限制

讨论里已经发现：同样的覆盖塔可以用“有限域上的曲线”来造，得到多项式环 F₂\[t\] 的版本，而那里的“哥德巴赫”有反例 t² + t（第 8.2 节）。所以只用覆盖塔的通用性质，推不出整数的哥德巴赫。需要额外的东西。本文的额外东西就是熵公设。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 3. 第二幅图：镜子与接触面

#figure(image("figures/fig2-mirror.svg", width: 100%))

== 3.1 图像

把 1 到 N − 1 排成一排。上排标出素数的位置，下排标出“镜子另一侧是素数”的位置（也就是 N − n 是素数的 n）。下排正好是上排关于中点 N/2 的镜像。#strong[上下两排对齐的地方就是一个接触点];，也就是一个两素数表示 N = n + (N − n)。哥德巴赫猜想就是：对每个偶数 N，至少有一个接触点。

#strong[加粗。]; 单个点没有面积，不好谈“接触多少”。所以先把素数“加粗”：在低分辨率下，我们只看得出一个数是否被 2、3、5 这些小素数整除。所有不被这些小素数整除的位置（图 2 的浅色底）就是“看起来像素数的区域”。分辨率越高（用来检查的小素数越多），这个区域就越接近真正的素数。在图 1 的语言里，这就是：在前几层覆盖里，都不落在“起点那一片”的点。

#strong[不上色的接触面。]; 加粗区域和它的镜像的重叠部分，叫接触面。它有一个漂亮的性质：可以逐个素数方向分开算，然后相乘。

- 对一个不整除 N 的素数 p：n 不能被 p 整除，N − n 也不能，所以每 p 个余数里要去掉 2 个；
- 对一个整除 N 的素数 p：n 被 p 整除和 N − n 被 p 整除是同一件事，每 p 个余数里只去掉 1 个。

把这些比例相乘，再和“两个独立随机数都是素数”的概率比较，得到的修正系数正好是第 1.3 节的奇异级数 𝔖(N)。这就是 Hardy–Littlewood 公式的来历：#strong[局部（每个余数方向）算出来的体积 × 连续方向的密度 = 预测的接触个数];。这类命题叫“局部–整体原理”。

#strong[镜子的固定方向。]; 对整除 N 的素数 p，镜子把“被 p 整除的那一片”映到它自己。这一片上的点，镜子两边都被 p 整除，除非恰好是 p 本身，否则都不是素数。这一片是镜子“钉死”的死区，永远不会有接触点（唯一例外是 N = 2p 时的 p + p）。下面的定义里我们把死区直接去掉。

== 3.2 精确说法

【构造，但计算是标准的】这一节的计算就是 Hardy–Littlewood 奇异级数的标准推导，只是换成了“加粗区域重叠体积”的说法。附录 A.4 给出严格版本：在适当的分辨率下，“预测接触率”乘以点数，渐近等于 𝔖(N)·N/(ln N)²，这一步用到已知的 Siegel–Walfisz 定理【定理】。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 4. 第三幅图：颜色与奇偶障碍

#figure(image("figures/fig3-colour.svg", width: 100%))

== 4.1 图像

给每个数上色：素因子个数（重复的也算）是奇数就涂红，是偶数就涂蓝。数学上这叫 Liouville 函数 λ(n)：红是 −1，蓝是 +1。#strong[所有素数都是红色的。];

现在用“只看余数”的眼睛去看（图 3 下排），颜色全部消失了，只剩“像不像素数”的浓淡。问题来了：

【定理】Selberg 的例子（奇偶现象，系统讲述见 Friedlander 与 Iwaniec 的《Opera de Cribro》）：可以构造一种“假素数”权重，它在只看余数的眼睛里和真素数一模一样（每个余数方向上的分布、大尺度的平均分布都一样），却全部落在蓝色的数上，一个素数也不含。

所以，#strong[任何只用“看不见颜色”的信息的论证，都不可能证明“某处一定有素数”];，自然也证明不了哥德巴赫。这叫#strong[奇偶障碍];。上一节的“不上色的接触面”就是看不见颜色的，它能算出预测公式，但不能保证预测兑现。

== 4.2 带颜色的接触面

【构造】讨论中提出：在接触区域里，把 λ(n)·λ(N − n) 加起来，得到#strong[带颜色的接触面]; C^±(N)。同色接触算 +1，异色接触算 −1。如果能证明“颜色在镜子两侧不相关”，就能排除 Selberg 那种“全是蓝色”的假素数。这是一个必要的方向，但它是否足够推出哥德巴赫，目前不知道（第 9.4 节）。

== 4.3 已知离它最近的结果【定理】

- #strong[Tao（2016）]; 证明了颜色在“平移”下不相关的一个平均版本：λ(n) 和 λ(n + h) 在对数平均意义下不相关。这里是 n 和 n + h（平移），不是 n 和 N − n（镜像），而且是平均，不是对每一个 N。
- #strong[Matomäki 与 Radziwiłł（2016）]; 证明了颜色在几乎所有短区间里都是一半红一半蓝，这是 Tao 证明的关键输入。
- #strong[Friedlander–Iwaniec（1998）与 Heath-Brown（2001）]; 在 x² + y⁴、x³ + 2y³ 这些特殊形状上跨过了奇偶障碍，靠的是一种叫“双线性估计”的工具。p + q = N 这个形状还没人找到对应的估计。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 5. 熵公设

== 5.1 图像：剩下的意外有多少

想象你站在镜子这边的一个随机位置 n 上。你知道两件事：

1. 你在第 w 层覆盖的哪一片上，也就是 n 除以 2、3、5、…、（不超过 w 的素数）的余数；
2. 你自己是不是素数。

问题：这些信息能帮你多大程度上猜中，镜子那边的 N − n 是不是素数？

- 第 1 件事（局部结构）当然有帮助。比如 N 是 3 的倍数而你不是，那 N − n 也不是 3 的倍数，镜子那边是素数的机会就变大。这部分帮助就是第 3 节的奇异级数，它能直接算出来。
- 问题是第 2 件事：#strong[在已经知道局部结构之后，“我是素数”这件事还能额外告诉你多少关于镜子那边的信息？];

信息论里，这个“额外的信息量”叫#strong[条件互信息];。如果它是 0，说明镜子两边“是不是素数”在局部结构之外互不相干：整数这个切片在局部结构之外没有任何隐藏的东西。

#strong[熵公设说的就是：随着 N 变大，这个额外信息量（按合适的单位量）趋于 0。];

用作者的话说：整数集可以定义为“下一个数所增加的广义熵信息量趋于 0”的结构。这句话有两种读法，它们落到同一条公设上：

- #strong[读法一，沿着“下一个数”：]; 每来一个新的偶数 N，就多一面镜子。这面镜子在局部结构之外带来的新信息，随 N 增大趋于 0。
- #strong[读法二，沿着覆盖塔的“下一层”：]; 分辨率每提高一层（多看一个素数方向），就有更多信息被局部结构解释掉。整数是“剩余信息趋于 0”的那个极限。这正是讨论中作者说的“先定义投射，再证明投射收敛，以收敛作为整数的定义”。

公设同时让 N 和分辨率 w 一起变大，所以两种读法是同一件事。

#strong[为什么要“按合适的单位量”。]; 素数很稀，一个随机数是素数的概率大约是 1/ln N，镜子两边同时是素数的概率大约是 1/(ln N)²，非常小。所以原始的信息量天然很小，说它“趋于 0”没有意义。合适的单位是“预测接触率”本身（第 3 节的不上色接触面）。这样量出来的信息量，如果一个接触点都没有，至少是 1（第 6 节）。公设说它趋于 0，这才是有内容的。

== 5.2 精确定义

固定一个偶数 N ≥ 6 和一个分辨率 w ≥ 1。记 W = 2·3·5·…（不超过 w 的素数的乘积；w \< 2 时 W = 1）。

- #strong[样本空间（去掉死区）：]; Ω#sub[N]; = { n : 1 ≤ n ≤ N − 1，n 与 N 互素 }，n 在其中均匀随机地取。
- #strong[三个随机变量：]; ξ = \[n 是素数\]，η = \[N − n 是素数\]，τ = n mod W（你在第 w 层的哪一片上）。这里 \[·\] 表示“成立取 1，不成立取 0”。
- #strong[每一片上的三个比例：]; 对每个余数 t，记 P(t) = 概率(τ = t)，以及
  - p#sub[t]; = 概率(ξ = 1 | τ = t)，
  - q#sub[t]; = 概率(η = 1 | τ = t)，
  - a#sub[t]; = 概率(ξ = η = 1 | τ = t)，
  - b#sub[t]; = p#sub[t];·q#sub[t];（如果镜子两边在这一片上独立，接触率应该是多少）。
- #strong[预测接触率（不上色的接触面）：]; K#sub[w];(N) = Σ#sub[t]; P(t)·b#sub[t];。
- #strong[实际接触率：]; R(N) = Σ#sub[t]; P(t)·a#sub[t]; = r\*(N)/φ(N)，其中 r\*(N) 是满足 n、N − n 都是素数且 n 与 N 互素的 n 的个数，φ(N) 是 Ω#sub[N]; 的元素个数。
- #strong[剩余信息量：]; I#sub[w];(N) = I(ξ; η | τ)，即给定 τ 时 ξ 与 η 的条件互信息（用自然对数）。
- #strong[归一化剩余信息量：]; Î#sub[w];(N) = I#sub[w];(N) / K#sub[w];(N)。如果 K#sub[w];(N) = 0，约定 Î#sub[w];(N) = +∞。

注意 r\*(N) 和通常的计数 r(N)（有序素数对 (p, q) 满足 p + q = N 的个数）最多差 1：差别只可能是 N = 2p 时的 p + p。

#strong[分辨率的选择。]; 取 w(N) = max(1, ⌊log₂ ⌊log₂ N⌋⌋)，也就是“N 的二进制位数的位数”，只用整数运算就能算出。这时 W \< 4#super[w]; ≤ (log₂ N)² ≤ (ln N)³（N 足够大时；用到初等事实：不超过 x 的素数之积小于 4#super[x];）。分辨率随 N 增大，但增长得极慢，保证每一片上仍有大量的点。例如 N = 10⁶ 到 3×10⁷ 时 w(N) = 4（W = 6），N = 4×10¹⁸ 时 w(N) = 5（W = 30）。

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[熵公设（E）【公设】]; 当偶数 N → ∞ 时，Î#sub[w(N)];(N) → 0。

#strong[弱熵公设（E′）【公设】]; 存在 N#sub[\*];，使得对所有偶数 N ≥ N#sub[\*];，都有 Î#sub[w(N)];(N) \< 1。

#strong[有效熵公设（E#sub[eff];）【公设】]; 弱熵公设成立，并且 N#sub[\*]; ≤ 4×10¹⁸。
]

E 推出 E′。E#sub[eff]; 是一个可以逐个 N 检验的陈述（附录 A.9 说明每个 Î(N) \< 1 都能用有限计算判定）。

== 5.3 公设在“对素数”和“对颜色”上的位置

这条公设直接谈论素数本身（ξ 是“是不是素数”），而不是加粗区域，也不是颜色。这一点很关键，第 8.3 节会说：正因为如此，它通得过奇偶障碍的测试；也正因为如此，它把最难的部分假设掉了。

#strong[和“随机模型”的关系。]; 说“素数在局部结构之外是随机的”要小心。Cramér 的朴素随机模型（把每个数独立地以 1/ln n 的概率当作素数）是错的：Maier（1985）证明它在某些短区间上的预测会失败。Granville（1995）指出，正确的做法是先把小素数的整除结构放进模型，再谈随机。熵公设可以看成这种“修正随机模型”在镜像关联上的信息论表述：先用局部结构解释掉能解释的，剩下的才要求是“无信息”的。

== 5.4 用真实素数算一下【数值事实】

我们用计算机对几个 N 算了 Î#sub[w];(N)，分辨率 w 从 1 到 13（脚本见 #raw("paper/compute_info.py");）：

#figure(table(columns: 8, align: left + horizon, stroke: 0.4pt + luma(160), inset: 5pt,
  table.header([#strong[N]], [#strong[w = 1（不看余数）]], [#strong[w = 3]], [#strong[w = 5]], [#strong[w = 7]], [#strong[w = 11]], [#strong[w = 13]], [#strong[r\*(N)]]),
  [1 000 000], [0.0738], [0.0044], [0.0044], [0.0021], [0.0092], [0.0935], [10 804],
  [1 000 002], [0.0111], [0.0111], [0.0030], [0.0012], [0.0070], [0.0931], [16 400],
  [10 000 000], [0.0683], [0.0036], [0.0036], [0.0014], [0.0018], [0.0124], [77 614],
  [30 030 000], [0.00043], [0.00043], [0.00043], [0.00045], [0.00079], [0.0050], [588 532],
))

同时，实际接触率与预测接触率之比 R/K，在 N = 10⁶ 时从 w = 1 的 0.70 上升到 w = 13 的 0.98，在 N = 10⁷ 时也是 0.70 → 0.98。

怎么读这张表：

- #strong[提高分辨率，剩余信息先下降。]; 例如 N = 10⁶ 时，不看任何余数，剩余信息量是 0.074；看到 3 这一层以后降到 0.004。被“解释掉”的那部分，就是奇异级数里 3 这个方向的贡献。N = 30 030 000 = 2·3·5·7·11·13·10⁵ 本身就被所有小素数整除，这些方向都是镜子的死区，已经被去掉了，所以从一开始剩余信息就很小。
- #strong[分辨率太高，剩余信息又上升。]; 这是因为每一片上的点太少了：当片数接近接触点个数时，有限样本的涨落会被当成“信息”。【启发式】大致有

  $ hat(I)_w (N) approx (1-rho_w)^2/(2(1-macron(p))^2) + "有接触可能的片数"/(2 r^* (N)), $

  其中 ρ#sub[w]; = ∏#sub[p\>w, p∤N];(1 − 1/(p−1)²) 是“还没看到的更高层”的修正，p̄ 是一片里一个点是素数的典型比例（N 越大越接近 0）。比如 N = 10⁷、w = 13：有接触可能的片数是 1980，1980/(2×77614) ≈ 0.0128，第一项约 0.0005，合计约 0.013，实际是 0.0124。第一项代表“还没解释掉的局部结构”，第二项代表“数据有限”。这就是为什么公设里分辨率要随 N 增长、但必须增长得很慢。
- #strong[公设实际用到的是哪一列。]; 按第 5.2 节的 w(N)，表里这几个 N 都有 w(N) = 4，W = 6，所以公设关心的值是 w = 3 那一列（w = 3 和 w = 4 的 W 相同）：0.0044、0.0111、0.0036、0.00043。更高分辨率的列只是为了展示“先降后升”。
- #strong[这张表不是证据。]; 它只说明在 3×10⁷ 以内，公设所说的那种“剩余信息很小”确实看得到。它对无穷远处什么也不保证，就像 4×10¹⁸ 以内的验证不保证哥德巴赫一样。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 6. 定理与证明

== 6.1 图像：“一个接触点都没有”要付出的信息代价

#figure(image("figures/fig4-phi.svg", width: 100%))

关键的观察只有一句话：#strong[如果镜子两边从来没有同时是素数，那么“我是素数”这件事本身就是关于镜子那边的强信息：它告诉你那边一定不是素数。]; 这个信息有多强？按第 5.1 节的单位量，至少是 1。

更一般地，设实际接触率是预测接触率的 x 倍。可以证明剩余信息量至少是

$ psi(x) = x ln x - x + 1 . $

图 4 画的就是这条曲线：它在 x = 1（实际 = 预测）时是 0，在 x = 0（一个接触都没有）时是 1。所以：

- 只要剩余信息量 #strong[小于 1];，x 就不可能是 0，也就是至少有一个接触点；
- 如果剩余信息量 #strong[趋于 0];，x 就必须趋于 1，也就是实际接触个数趋于预测个数。

这就是全部的证明思路。

== 6.2 定理 A【本文证明】

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[定理 A.]; 设 N ≥ 6 是偶数，w ≥ 1。则

$ hat(I)_w (N) >= psi((R(N))/(K_w (N))). $

特别地，如果 Î#sub[w];(N) \< 1，那么 N 可以写成两个素数之和 N = p + q，其中 p、q 都不整除 N；并且这样的表示个数至少是 x(Î)·K#sub[w];(N)·φ(N)，其中 x(η) 是方程 ψ(x) = η 在 \[0, 1\] 里的唯一解。
]

#strong[证明（三步）。]; 完整细节见附录 A.3。

1. #strong[把信息集中到“接触”这一件事上。]; 互信息 I(ξ; η | τ) 是每一片上“实际的联合分布”相对于“两边独立的分布”的距离（相对熵）的平均。只看“是否接触”这一个事件，距离只会变小（数据处理不等式）。所以每一片上，距离至少是 d(a#sub[t]; ‖ b#sub[t];)，即“接触概率 a#sub[t];”相对于“独立时的接触概率 b#sub[t];”的二元相对熵。
2. #strong[二元相对熵的一个下界。]; 对任意 0 ≤ a ≤ 1、0 \< b \< 1，都有 d(a ‖ b) ≥ b·ψ(a/b)。这只用到不等式 ln y ≥ 1 − 1/y（附录 A.2）。
3. #strong[对各片取平均。]; ψ 是凸函数，用 Jensen 不等式把各片的 b#sub[t];·ψ(a#sub[t];/b#sub[t];) 合起来，得到 I ≥ K·ψ(R/K)。两边除以 K 就是定理。

如果一个两素数表示都没有，R = 0，ψ(0) = 1，所以 Î ≥ 1。□

#strong[这个证明对任何集合都成立。]; 把“素数”换成任何一个集合 A，定理 A 照样成立，证明一个字都不用改。素数的特殊性全在公设里，推导里一点都没有用到。这是“愚蠢”的第一层意思。

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[推论 A′.]; 弱熵公设 E′ 推出：每个偶数 N ≥ N#sub[\*]; 都是两个素数之和。

#strong[推论 A″.]; 有效熵公设 E#sub[eff]; 推出完整的哥德巴赫猜想：N ≥ 4×10¹⁸ 由推论 A′ 给出；6 ≤ N ≤ 4×10¹⁸ 由 Oliveira e Silva、Herzog、Pardi（2014）的计算验证给出；4 = 2 + 2。
]

#strong[关于“足够大”。]; 熵公设 E 是一个极限陈述，它不告诉我们“从哪个 N 开始”Î 小于 1。所以 E 只推出“足够大的偶数都成立”，这个“足够大”是不可计算的。要和计算机验证拼成完整的猜想，必须用有效版 E#sub[eff];。

== 6.3 定理 B【本文证明】

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[定理 B.]; 熵公设 E 推出 Hardy–Littlewood 渐近公式：当偶数 N → ∞ 时，

$ r(N) = (1+o(1)) frak(S)(N) N/(ln N)^2 . $
]

#strong[证明思路。]; 由定理 A，Î → 0 推出 ψ(R/K) → 0，所以 R/K → 1，也就是实际接触率渐近等于预测接触率。剩下的是算预测接触率：这就是第 3 节的“不上色接触面 = 奇异级数”，用 Siegel–Walfisz 定理（素数在余数类里的均匀分布）可以严格算出 K#sub[w];(N)·φ(N) = (1 + o(1))·𝔖#sub[w];(N)·N/(ln N)²，其中 𝔖#sub[w];(N) 是只用到不超过 w 的素数的截断奇异级数，当 w → ∞ 时趋于 𝔖(N)。细节见附录 A.4、A.5。□

所以熵公设不仅推出哥德巴赫，还推出了比哥德巴赫强得多的东西：表示个数的精确渐近公式。这是“愚蠢”的第二层意思：公设比要证的结论强太多。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 7. 这条公设到底有多强

== 7.1 夹逼【本文证明】

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[命题 C.]; 对任意偶数 N 和分辨率 w，

$ psi(R/K) <= 1/K sum_t P(t) b_t psi(a_t/b_t) <= hat(I)_w (N) <= 1/K sum_t P(t) (a_t-b_t)^2/(b_t (1-p_t)(1-q_t)), $

其中求和只对 b#sub[t]; \> 0 的片进行。
]

右边的上界就是“每一片上实际接触率偏离独立预测的相对误差的平方”的加权平均（附录 A.6）。所以：

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
剩余信息量趋于 0，#strong[大致等价于];：在每一片（每个余数类）上，Hardy–Littlewood 公式的相对误差在平均意义下趋于 0。
]

中间一项趋于 0，说的是“按 P(t)b#sub[t]; 加权，各片的比值 a#sub[t];/b#sub[t]; 在测度意义下趋于 1”；右边一项趋于 0，说的是“均方意义下趋于 1”；两者之间只有大偏差的处理差别。最左边一项只给出整体的 R/K → 1。

== 7.2 一个公认的猜想推出熵公设

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[猜想 HL-AP【猜想】（Hardy–Littlewood 猜想在小模数余数类中的一致形式）.]; 对任意固定的 A \> 0，对所有模数 q ≤ (ln N)#super[A]; 和所有满足 gcd(t(N − t), q) = 1 的余数 t，一致地有

$ \#\{n <= N-1 : n equiv t space (op("mod") q), n "与" N-n "都是素数"\} \ = (1+o(1)) N/(q (ln N)^2) product_(p divides q) (p/(p-1))^2 product_(p divides.not q) beta_p (N), $

其中 β#sub[p];(N) = (1 − ν#sub[p];/p)(1 − 1/p)#super[−2];，p | N 时 ν#sub[p]; = 1，否则 ν#sub[p]; = 2。
]

这是 Hardy–Littlewood 关于“一对线性形式同时取素数”的猜想的特殊情形，加上对小模数的一致性。q = 1 时它就是第 1.3 节的公式（因为 ∏ β#sub[p];(N) = 𝔖(N)）。

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[命题 D.]; 猜想 HL-AP 推出熵公设 E。
]

证明梗概见附录 A.7：在 HL-AP 下，每个可能接触的片上 a#sub[t];/b#sub[t]; = (1 + o(1))·ρ#sub[w];，而 ρ#sub[w]; = ∏#sub[p\>w, p∤N];(1 − 1/(p − 1)²) = 1 + O(1/w) → 1；不可能接触的片贡献可以忽略；代入命题 C 的上界即得。

== 7.3 结论

熵公设夹在两个陈述之间：

#align(center)[HL-AP（猜想） $==>$ 熵公设 E $==>$ 二元 Hardy–Littlewood 渐近公式 $==>$ 足够大的偶数的哥德巴赫]

所以熵公设基本上就是 Hardy–Littlewood 猜想换了一身信息论的衣服。它是“对的方向”（数学界普遍相信 HL-AP），但它离“已证明”的距离，和 Hardy–Littlewood 猜想一样远。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 8. 用反例检验这条公设

一个好的公设至少要能排除我们已知“哥德巴赫失败”的结构。下面三个反例来自今天的讨论。

== 8.1 稀疏删除的集合【本文证明】

#strong[图像。]; 从素数里删掉一小撮，删得极其稀疏，使得删完之后的集合在统计上和素数一模一样（密度、每个余数方向上的分布都一样），但在某些特定的偶数上，所有接触点都被删光了。

#strong[精确构造（附录 A.8）。]; 取 N₁ = 10，N#sub[k+1]; = 2#super[N#sub[k];];。对每个 k，删掉所有满足 N#sub[k];/2 ≤ q \< N#sub[k]; 且 N#sub[k]; − q 也是素数的素数 q。剩下的集合记作 A。则：

- A 的计数函数和素数一样：π#sub[A];(x) = π(x)·(1 + O(ln ln x / ln x))；对每个固定的模数，A 在各余数类里的分布也和素数一样；
- 对每个 k，N#sub[k]; 不能写成 A 中两个元素之和；
- 因此由定理 A（它对任何集合都成立），A 版本的剩余信息量在每个 N#sub[k]; 上都至少是 1，A 违反熵公设。

#strong[这说明什么。]; 熵公设不是一个统计性质，而是一个对每个 N 都要成立的逐点性质。所有只看密度和分布的“统计”公设，都会被这个集合骗过；熵公设不会。

== 8.2 F₂\[t\] 里的 t² + t【本文证明 + 定理】

在系数只有 0 和 1 的多项式世界里，不可约多项式扮演素数的角色。这里要加一个限制，作为“1 ≤ n ≤ N − 1”的类比：两个加数的次数都不超过 N 的次数。（不加限制时反例不成立：t² + t = (t³ + t + 1) + (t³ + t² + 1)，两个都不可约，最高次项在系数 0、1 的世界里互相抵消。）在这个限制下，次数不超过 2 的不可约多项式只有 t、t + 1、t² + t + 1 三个，两两相加凑不出 t² + t。把第 5.2 节的定义照搬过去，定理 A 的证明一字不改，给出：在 N = t² + t 这一点上剩余信息量至少是 1。所以“熵公设在每一个 N 上都成立”这种版本，在 F₂\[t\] 里是错的。

但熵公设是一个极限陈述，低次数的反例不否定它的“足够大”版本。【定理】在函数域里，次数足够高时已有正面结果：Bender（2014）对 q 为奇数、并且 q 相对于次数足够大的 F#sub[q];\[t\] 证明了二元哥德巴赫的类比；Sawin 与 Shusterman（2022）在其论文中指出，他们的方法也给出函数域上的哥德巴赫类比（适用条件的细节我们没有逐条核对）。这与讨论中的“两栋楼”图像一致：低处靠少数房间硬凑，可能失败；高处靠统计，预测会兑现。

== 8.3 Selberg 的奇偶例子【构造 + 定理】

#strong[图像。]; Selberg 的假素数在“只看余数”的眼睛里和真素数一样，却一个素数也不含。

#strong[对公设的检验。]; 设想一个“看不见颜色的熵公设”：把第 5.2 节里的 ξ、η 换成“在加粗区域里”这类只靠余数就能判断的性质。这样的公设说的只是筛法能看到的东西，它对 Selberg 的假素数和对真素数同样成立，因此不可能推出“有素数接触”。这就是奇偶障碍在信息论语言里的样子。

熵公设通过这个测试，原因很简单：它的 ξ、η 就是“是不是素数”本身，它直接看得见颜色（素数全是红色）。

#strong[这正是它愚蠢的地方。]; 奇偶障碍不是被跨过去了，而是被公设假设掉了。一个真正的证明需要从“看不见颜色”的可证信息，加上某种“看得见颜色”的、可以被证明的两点估计（讨论中称为特性清单 P 的第四条），推出接触点存在。熵公设跳过了“可以被证明”这一步。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 9. 和已知数学的关系

== 9.1 Tao 的熵递减论证：一个“已被证明的”同类陈述

【定理】Tao（2016）证明对数平均的两点 Chowla 猜想时，用到一个他称为“熵递减论证”的工具。粗略地说：在每一段足够长的尺度范围里，总能选出一个尺度，使得“一段连续的 λ 值”和“n 对这一尺度上各个素数取的余数”之间的互信息很小。Tao 说它是香农熵不等式的一个简单推论。

【构造，本文的解读】这正是“下一层增加的信息量很小”的一个#strong[定理版本];。它之所以能被证明，是因为有一个总预算：一段 H 个 λ 值的熵最多是 H·ln 2，各尺度上的信息增量加起来不能超过这个预算，所以总有某些尺度上的增量很小。

熵公设和它的区别有三点：

#figure(table(columns: 3, align: left + horizon, stroke: 0.4pt + luma(160), inset: 5pt,
  table.header([#strong[]], [#strong[Tao 的熵递减]], [#strong[熵公设]]),
  [关联方式], [平移：n 与 n + h], [镜像：n 与 N − n],
  [看的对象], [颜色 λ], [素数本身],
  [成立方式], [对数平均、可以挑选尺度], [对每一个 N],
))

最后一行是根本区别。镜像关联里，每个 N 是一次独立的“实验”，各个 N 之间没有共享的信息预算，所以无法用“总量有限、增量必然变小”的论证。这就是为什么在镜像情形，我们只能把“增量趋于 0”当作公设。

== 9.2 Bombieri–Vinogradov、GRH 与 Alpöge 的公告

【定理】Bombieri–Vinogradov 定理（Bombieri 1965）说素数在“一半长度”以内的模数上平均分布均匀，这是证明里能无条件使用的最强的分布信息之一。它控制的是每一片上的 p#sub[t];、q#sub[t];（单侧信息），不控制 a#sub[t];（两侧同时的信息）。

【已公告，未经同行评审】2026 年 11 月 20 日，Levent Alpöge 公布了一个在 Claude 协助下得到的 Lean 形式化证明，目标是黎曼猜想以及 Dirichlet L 函数的广义黎曼猜想。Andrew Sutherland 和 Michael Rubinstein 各自独立重新运行了形式验证；Lean FRO 与 Mathlib Initiative 的联合声明只认证了 Mathlib 中 #raw("RiemannHypothesis"); 这一陈述的形式证明。目前没有同行评审，数学家对论证本身的理解还在进行中。

目前已知，GRH 只能推出“几乎所有偶数都成立”（Hardy–Littlewood 1924 的思路）以及三素数版本，还推不出“每一个偶数都成立”。【启发式】一个直观的解释和第 9.1 节一样：GRH 是关于单个 L 函数的零点、也就是“单侧”的信息，而二元哥德巴赫要的是镜子两侧同时的信息。

== 9.3 三素数为什么能做：多一个变量就多一份预算

【定理】Vinogradov 与 Helfgott 能证明三素数版本，靠的是圆法里的“小弧估计”：素数不和任何非有理的频率共振。

【构造，类比】用本文的语言：三个素数时，“镜子”变成一整个二维的家族（N = p + q + r，固定 p 后对 q + r 是一面镜子，p 本身也在变）。对 p 的平均提供了一份共享的预算，就像第 9.1 节的熵预算。两个素数时没有这份平均，每面镜子只能靠自己。

== 9.4 Chowla 型猜想推出什么

Preobrazhenskiĭ 与 Preobrazhenskaya 的预印本（arXiv:1405.0682，未经同行评审）称，一个推广的 Chowla 猜想（关于 Möbius / Liouville 函数的关联）借助 Bombieri 的结果基本上推出孪生素数猜想。【定理】Polymath 计划（2014）证明：在推广的 Elliott–Halberstam 猜想下，要么孪生素数猜想成立，要么每个足够大的偶数与某个两素数之和相差不超过 2。

我们没有找到任何已发表的、从 Chowla 型猜想（只关于颜色 λ 的关联）推出二元哥德巴赫的结果。所以第 4.2 节“颜色在镜像下不相关”是一个必要方向，但它本身是否足够，目前不知道。这也是本文把公设直接写在素数上、而不是写在颜色上的原因。

== 9.5 Green–Tao：同样的形状，但他们的清单是可证明的

【定理】Green 与 Tao（2008）证明素数含有任意长的等差数列，证明的形状正是讨论中说的“特性清单 P”：他们挑出一张“伪随机”性质清单，证明满足它的任何集合（在一个满足它的权重下有正密度）都含长等差数列，再证明素数满足它。

熵公设也是这个形状：“满足熵公设的任何集合都满足哥德巴赫”（定理 A，对任何集合成立）。区别在于：Green–Tao 的清单可以被证明对素数成立，而熵公设不能（至少现在不能）。等差数列只要求“有限复杂度”的关联，二元哥德巴赫和孪生素数则属于“无限复杂度”的关联，正好落在 Green–Tao 方法够不到的地方。

#line(length: 100%, stroke: 0.4pt + luma(170))

== 9.6 相关工作：这个思路有没有人做过

#strong[一句话：]; 熵公设的核心，也就是“扣掉余数结构以后，镜子两边互不相干”，已经有一百年的历史，它就是 Hardy–Littlewood 猜想背后的独立性启发式。在我们检索到的文献里，没有人把它写成“按接触面归一的条件互信息”。这部分是新的写法，但数学内容没有超出 Hardy–Littlewood。

#strong[第一类：独立性启发式本身【定理 / 已发表】];

- #strong[图像：]; 先按每个素数方向算出“两边都不被它整除”的比例，再假设不同方向互不相干，乘起来就是预测。这正是第 3 节的不上色接触面。
- #strong[Hardy 与 Littlewood（1923）]; 用圆法推出了 𝔖(N)·N/(ln N)² 这个公式，但没有证明它。
- #strong[Pólya（1959）]; 用纯概率的语言重新推导同类公式：先算每个素数 p 上的局部比例，然后直接写道“这些事件独立吗？我们不知道，但先假设它们独立。”这句话和熵公设说的是同一件事，只是没有用信息量来度量“独立到什么程度”。
- #strong[Granville（1995）和 Banks、Ford、Tao（arXiv:1908.08613）]; 发展了“先把余数结构放进模型、再谈随机”的随机素数模型。第 5.3 节已经说过，熵公设可以看成这类修正随机模型在镜像关联上的表述。

#strong[第二类：平均意义下已经证明的结果【定理】];

- #strong[图像：]; 熵公设要求每一面镜子都“几乎无剩余信息”。已经证明的是：大多数镜子是这样。
- #strong[几乎所有偶数：]; Chudakov（1937）、van der Corput（1937）和 Estermann（1938）各自独立证明，不能写成两素数之和的偶数在全体偶数中所占比例趋于 0；Montgomery 与 Vaughan（1975）把例外的个数压到 X 的某个小于 1 的幂次以下。
- #strong[大多数 N 上的渐近公式：]; Matomäki、Radziwiłł、Tao（2017 年预印本，后发表于 Proc. London Math. Soc.）证明，对区间 \[X, X + H\] 中的大多数偶数 N（H 至少是 X#super[8/33+ε];），Λ(n)Λ(N − n) 的和符合 Hardy–Littlewood 的预测；同一篇文章也处理了平移 Λ(n)Λ(n + h) 对大多数 h 的情形。用本文的话说，这接近于“熵公设对大多数 N 成立”。（他们的结果是否对每个余数类都成立，我们没有核对，所以这里只说“接近”。）

#strong[第三类：用信息论研究素数的工作];

- #strong[Kontoyiannis（arXiv:0710.4076）]; 用熵的方法重新推出 Chebyshev 关于素数分布的经典估计。它研究的是一个随机整数的素因子分解，不涉及两个数之间的关联。
- #strong[Tao（2016）]; 的熵递减论证（第 9.1 节）是目前把信息论用在素数两点关联上最成功的例子，但它处理的是 Liouville 函数在平移下的关联，而且是对数平均意义下的。
- 我们还检索到几篇 arXiv 预印本，用相对熵或熵研究素数在余数类上的分布、或素数指示序列本身的复杂度，它们都只涉及单点统计，不涉及镜像两点关联。本文不把它们作为依据。

#strong[为什么这个思路“很直接”，却没有人这样写];

【本文的判断】把“独立性”改写成“条件互信息趋于 0”，并没有让它变得更容易证明。Tao 的熵方法之所以能成功，是因为所有尺度共用一份有上限的信息预算：一段 λ 值的总熵有上界，各尺度的信息增量加起来不能超过它，所以总有某些尺度上的增量很小。镜像关联里，每个 N 是一次独立的实验，各个 N 之间没有这样一份共用的预算，信息量的语言因此带不来新的证明工具。定理 A 和命题 C 本身也只用到几条标准的信息论不等式，熟悉这些工具的人会认为是顺手可得的结论。所以本文的贡献是表述上的：把哥德巴赫与 Hardy–Littlewood 之间的关系，用一句可以计算、可以检验的话说清楚，并精确量出“多强才够”。

#strong[检索的局限。]; 以上结论来自 2026 年 12 月的网络检索和对所列文献的逐篇核对。检索只能说明我们没有找到先例，不能保证没有人这样写过。

= 10. 为什么说它“极其愚蠢”：平行公设的类比，以及它在哪一层成立

== 10.1 作者的类比

作者指出：这个证明依赖一个先验定义，就像“两条平行线永不相交”。欧几里得几何的第五公设不是被证明的，而是被选定的；选了它，就有了欧几里得几何的全部定理。同样，如果我们把“剩余信息趋于 0”当作整数的定义，哥德巴赫就成了定理。

== 10.2 类比成立的部分

- #strong[形式上成立。]; 定理 A 和 B 是严格的“公设 ⇒ 结论”。
- #strong[公设有自然的意义。]; 它就是局部–整体原理的信息论版本：整数这个切片在局部结构之外没有隐藏的信息。这和“平行线不相交”一样，是一个关于“空间是平的”的陈述，只不过这里的“平”指“没有隐藏关联”。

== 10.3 类比在哪一层成立

把“整数”分成两层来看。

#strong[第一层：我们通常说的标准整数。]; 讨论中的“岔路一”说过，只要保留“+1”和乘法，整数就是唯一的（它是带 1 的环里的初始对象；二阶的皮亚诺公理只有一个模型）。在这一层，哥德巴赫猜想和有效版熵公设都是“Π₁ 陈述”：每个 Î(N) \< 1 都可以用有限计算判定（附录 A.9），所以只要它是假的，就存在一个具体的 N 让它失败，而这个失败可以被一次有限计算证实。由此得到一个反直觉的事实：#strong[这类陈述如果独立于我们的公理系统（既不能证明也不能否证），那它在标准整数上就一定是真的];，因为假的话反例本身就是一个证明。（这里要求公理系统是一致的，并且包含基本算术，例如 Robinson 算术 Q、皮亚诺算术或 ZFC。）所以在这一层没有选择：它要么真、要么假，只是我们还不知道是哪个。

#strong[第二层：更广义的“整数世界”。]; 一阶的皮亚诺算术（PA）除了标准整数，还有许多“非标准模型”：它们满足同样的公理，但含有“无穷大的整数”。在这一层，情况就不同了：

- #strong[如果哥德巴赫猜想独立于 PA：]; 满足它的整数世界和不满足它的整数世界都存在。不满足的那些世界里，反例落在某个无穷大的偶数上；标准整数一定属于满足的那一族。这时把公设当作定义，确实像平行公设一样：它是在许多同样合法的“整数世界”里挑出一族。这正是作者直觉成立的地方。
- #strong[如果哥德巴赫猜想在 PA 里可以证明（或可以否证）：]; 所有整数世界的答案都一样，就没有可选的余地。
- #strong[熵公设本身也一样。]; 有效版是 Π₁ 陈述，规律同上。极限版 E 不是 Π₁ 的：即使它在标准整数上是假的，也可能有非标准的世界满足它。在那里成立的结论一般传不回标准整数，只有一种例外：如果那个世界里的门槛 N#sub[\*]; 是一个普通（标准）的整数，那么“对所有 N ≥ N#sub[\*];，Î(N) \< 1”作为 Π₁ 陈述在标准整数上也成立（Π₁ 陈述从模型向下保持）。

#strong[准确的说法是：]; 对标准整数，公设不能“选择”，只能是真或假；在非标准的整数世界这一层，如果哥德巴赫猜想独立于 PA，公设就像平行公设一样在挑选一族整数世界，而标准整数总在“哥德巴赫成立”那一边。

== 10.4 那这篇文章的价值在哪

1. #strong[它把哥德巴赫翻译成一句干净的话：]; “整数切片在局部结构之外没有剩余信息”。这句话的每个词都有精确定义，而且可以用计算机检验到很大的 N。
2. #strong[它精确地量出了“多强才够”：]; 剩余信息小于 1 就够推出哥德巴赫；趋于 0 就推出 Hardy–Littlewood 公式；而 HL-AP 推出它。
3. #strong[它说清楚了真正的难点在哪：]; 推导是平凡的，所以任何真正的证明都必须在“证明公设”这一步付出全部代价，而这一步必须跨过奇偶障碍。
4. #strong[它是一个诚实的示范：]; 一个人和几个大语言模型在一天的协作里，可以把一个模糊的直觉（“整数是收敛出来的”“熵趋于 0”）变成精确的数学陈述，并且准确地看到它离证明还有多远。这件事本身不愚蠢。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 11. 方法说明与致谢

本文由作者与多个大语言模型协作完成，参与的模型有 Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi 和 Gemini，协同工具是 mobe（https:/\/github.com/Hyprial/mobe/）。讨论记录都在本仓库的 #raw("discussions/"); 目录。

- #strong[前期讨论（part 1）：]; 作者此前与其他模型的一段完整对话（记录里只标“用户”和“助手”，没有注明具体是哪个模型）。本文的几条主线在那里已经出现：不用“数”而用某种结构或空间来重新表述问题；把 (p, q, i) 当作空间里的坐标；加法空间和乘法空间的区别，归结为平移和伸缩；怀疑“整数”这个概念本身是否只是某种结构的特例；定义广义素数，寻找“广义结构”和“闭合桥”。
- #strong[2026 年 12 月 26 日的讨论（part 2 与收敛总结）：]; 作者与 Claude 在这一天的中文对话，把上面的方向推进到阿代尔空间、局部–整体原理、奇偶障碍、接触面和熵。
- #strong[来自作者的想法：]; 用空间而不是数来思考；先定义投射、以收敛定义整数；用对称和破缺理解加法与乘法；用球的接触面定义熵；“整数的熵定义”这条公设本身，以及它与平行公设的类比；论文的标题和结论。
- #strong[Claude 在本文中的工作：]; 把这些想法和已有数学对接（阿代尔、局部–整体原理、奇偶障碍、熵递减）；把“熵定义”写成精确公设；写出并检查定理 A、B 和命题 C、D 的证明；计算数值表；用网络检索核实参考文献；把核心证明写成 Lean 4 形式化证明（附录 B）。

文中所有标注为【定理】的引用都经过检索核实（作者、标题、年份、出处）。讨论记录 part 1 中提到的若干 2026 年预印本没有核实，本文没有使用。数学推导由大语言模型写出，作者不是数学家；我们尽力标明每一处的性质，但仍可能有错误，欢迎指正。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 附录 A：符号与完整证明

== A.1 信息论的基本事实【定理】

以下见 Cover 与 Thomas，《Elements of Information Theory》第 2 版（2006），第 2 章。所有对数都是自然对数，约定 0·ln 0 = 0。

- #strong[相对熵。]; 对有限集合上的概率分布 P、Q，D(P ‖ Q) = Σ#sub[x]; P(x) ln(P(x)/Q(x)) ≥ 0。
- #strong[条件互信息。]; I(ξ; η | τ) = Σ#sub[t]; P(τ = t)·D(P#sub[(ξ,η)|t]; ‖ P#sub[ξ|t]; ⊗ P#sub[η|t];)。
- #strong[对数和不等式。]; 对非负数 u#sub[i]; 和正数 v#sub[i];，Σ u#sub[i]; ln(u#sub[i];/v#sub[i];) ≥ (Σu#sub[i];) ln(Σu#sub[i]; / Σv#sub[i];)。由此得#strong[数据处理不等式];：把若干格子合并，相对熵不增。
- #strong[χ² 上界。]; D(P ‖ Q) ≤ ln(1 + χ²(P ‖ Q)) ≤ χ²(P ‖ Q)，其中 χ²(P ‖ Q) = Σ#sub[x]; (P(x) − Q(x))²/Q(x)。（第一个不等号是 Jensen 不等式应用于凹函数 ln。）

下文 φ(n) 一律表示欧拉函数（1 到 n 中与 n 互素的整数个数），ψ 表示下面定义的函数。

记二元相对熵 d(a ‖ b) = a ln(a/b) + (1 − a) ln((1 − a)/(1 − b))，以及

$ psi(x) = x ln x - x + 1 quad (x >= 0), quad psi(0) = 1. $

ψ 在 \[0, ∞) 上严格凸（ψ″(x) = 1/x），ψ(1) = 0 是唯一零点，在 \[0, 1\] 上从 1 严格递减到 0，在 \[1, ∞) 上严格递增到 +∞。

== A.2 引理 1【本文证明】

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
对 0 ≤ a ≤ 1、0 \< b \< 1，有 d(a ‖ b) ≥ b·ψ(a/b) = a ln(a/b) − a + b。
]

#strong[证明.]; 若 a \< 1，令 y = (1 − a)/(1 − b) \> 0。由 ln y ≥ 1 − 1/y 得

(1 − a) ln((1 − a)/(1 − b)) ≥ (1 − a) − (1 − b) = b − a。

若 a = 1，左边这一项为 0，而 b − a = b − 1 \< 0，不等式仍成立。两种情形都加上 a ln(a/b) 即得。□

== A.3 定理 A 的证明【本文证明】

沿用第 5.2 节记号。若 K = 0，按约定 Î = +∞，定理平凡。设 K \> 0。

#strong[第一步.]; 固定一片 t，设 b#sub[t]; \> 0。条件分布 P#sub[(ξ,η)|t]; 是一个 2×2 表，四格概率为 (a#sub[t];, p#sub[t]; − a#sub[t];, q#sub[t]; − a#sub[t];, 1 − p#sub[t]; − q#sub[t]; + a#sub[t];)；独立分布的四格为 (b#sub[t];, p#sub[t];(1 − q#sub[t];), (1 − p#sub[t];)q#sub[t];, (1 − p#sub[t];)(1 − q#sub[t];))。把后三格合并（数据处理不等式），得

D(P#sub[(ξ,η)|t]; ‖ P#sub[ξ|t]; ⊗ P#sub[η|t];) ≥ d(a#sub[t]; ‖ b#sub[t];)。

（若 b#sub[t]; = 1，则 p#sub[t]; = q#sub[t]; = a#sub[t]; = 1，此项为 0，而 b#sub[t]; ψ(a#sub[t];/b#sub[t];) = ψ(1) = 0，下面的不等式照样成立。）

#strong[第二步.]; 由引理 1，d(a#sub[t]; ‖ b#sub[t];) ≥ b#sub[t]; ψ(a#sub[t];/b#sub[t];)。

若 b#sub[t]; = 0，则 p#sub[t]; = 0 或 q#sub[t]; = 0，于是 a#sub[t]; ≤ min(p#sub[t];, q#sub[t];) = 0，此片对 I 的贡献 ≥ 0，对 R 的贡献为 0。所以

$ I = sum_t P(t) D_t >= sum_(t: b_t > 0) P(t) b_t psi(a_t \/ b_t). $

#strong[第三步.]; 令权重 ω#sub[t]; = P(t) b#sub[t]; / K（对 b#sub[t]; \> 0 的 t），则 Σ ω#sub[t]; = 1。由 ψ 的凸性和 Jensen 不等式，

$ sum_t omega_t psi(a_t \/ b_t) >= psi(sum_t omega_t a_t \/ b_t) = psi(1/K sum_t P(t) a_t) = psi(R \/ K). $

（第二个等号用到 b#sub[t]; = 0 的片 a#sub[t]; = 0。）合起来得 I ≥ K·ψ(R/K)，即 Î ≥ ψ(R/K)。

#strong[结论部分.]; 若 Î \< 1，则 ψ(R/K) \< 1 = ψ(0)，所以 R \> 0，即存在 n ∈ Ω#sub[N]; 使 n 与 N − n 都是素数，且 gcd(n, N) = 1，故 p = n、q = N − n 都不整除 N。又 ψ 在 \[0, 1\] 上严格递减，ψ(R/K) ≤ Î 推出 R/K ≥ x(Î)（若 R/K ≥ 1 则显然），所以 r\*(N) = R·φ(N) ≥ x(Î)·K·φ(N)。□

注意整个证明没有用到“素数”的任何性质：把素数换成任意集合 A，结论照样成立。

== A.4 引理 K：预测接触率的渐近【本文证明，用到 Siegel–Walfisz】

#block(fill: luma(242), inset: 10pt, radius: 4pt, width: 100%)[
#strong[引理 K.]; 设 w = w(N) → ∞，且 W = ∏#sub[p≤w]; p ≤ (ln N)#super[3];。则

$ K_w (N) phi(N) = (1+o(1)) frak(S)_w (N) N/(ln N)^2, \ frak(S)_w (N) = product_(p <= w\ p divides.not N) (1 - 1/(p-1)^2) product_(p divides N) p/(p-1), $

并且 1 ≤ 𝔖#sub[w];(N)/𝔖(N) ≤ exp(2/(w − 1))（w ≥ 3）。
]

（w(N) = max(1, ⌊log₂⌊log₂ N⌋⌋) 时，W \< 4#super[w]; ≤ (log₂ N)² ≤ (ln N)³ 对足够大的 N 成立，满足条件；N ≥ 256 时 w(N) ≥ 3。）

#strong[用到的定理.]; Siegel–Walfisz 定理（例如见 Davenport，《Multiplicative Number Theory》第 3 版）：对任意 A \> 0，对 q ≤ (ln x)#super[A]; 和 gcd(a, q) = 1，一致地有 π(x; q, a) = li(x)/φ(q) + O#sub[A];(x·exp(−c#sub[A]; √ln x))，其中 li(x) \~ x/ln x。

#strong[证明.]; 记 g = gcd(N, W)，M = 所有整除 N 且大于 w 的素数之积（所以 gcd(M, W) = 1）。

#emph[(i) 每片的点数.]; 若 t 与 g 不互素，则 Ω#sub[N,t]; = ∅。否则，n ≡ t (mod W) 且 gcd(n, N) = 1 等价于 n ≡ t (mod W) 且 gcd(n, M) = 1。由容斥原理和中国剩余定理，

|Ω#sub[N,t];| = Σ#sub[d|M]; μ(d)·(N/(dW) + O(1)) = (N/W)·φ(M)/M + O(2#super[ω(N)];)。

因为 2#super[ω(N)]; = N#super[o(1)]; 而 N/W ≥ N/(ln N)#super[3];，误差是相对的 o(1)。所以所有非空片的 P(t) = |Ω#sub[N,t];|/φ(N) 都等于 (1 + o(1))·(N/W)(φ(M)/M)/φ(N) = (1 + o(1))·(1/W)·(g/φ(g))（用到 φ(N)/N = (φ(g)/g)(φ(M)/M)）。

#emph[(ii) 每片的素数比例.]; 若 gcd(t, W) = 1：Ω#sub[N,t]; 中的素数就是不超过 N − 1、≡ t (mod W)、不整除 N 的素数，个数为 π(N − 1; W, t) − O(ω(N))。由 Siegel–Walfisz，

p#sub[t]; = (1 + o(1))·(W/φ(W))·(M/φ(M))/ln N，

对 t 一致。同理，若 gcd(N − t, W) = 1，q#sub[t]; 有同样的渐近（因为 N − n 遍历 Ω#sub[N, N−t]; 中的元素）。

若 gcd(t, W) \> 1（但 gcd(t, g) = 1），则某个 p ≤ w 整除这一片的所有 n，片里至多一个素数（即 p 本身），所以 p#sub[t]; ≤ 1/|Ω#sub[N,t];|。同理处理 gcd(N − t, W) \> 1 的 q#sub[t];。

#emph[(iii) 求和.]; 称 gcd(t(N − t), W) = 1 的片为“好片”。坏片对 K 的总贡献至多 Σ#sub[t]; P(t)/|Ω#sub[N,t];| ≤ W/φ(N) = o(1/(ln N)²)。好片的个数是

G = ∏#sub[p≤w, p|N];(p − 1)·∏#sub[p≤w, p∤N];(p − 2)。

所以

K·(ln N)² = (1 + o(1))·G·(1/W)(g/φ(g))·(W/φ(W))²(M/φ(M))²。

两边乘以 φ(N)/N = (φ(g)/g)(φ(M)/M)：

K φ(N)(ln N)²/N = (1 + o(1))·(G W/φ(W)²)·(M/φ(M))。

逐个素数检查：p ≤ w、p | N 时，G W/φ(W)² 的因子是 (p − 1)p/(p − 1)² = p/(p − 1)；p ≤ w、p ∤ N 时是 (p − 2)p/(p − 1)² = 1 − 1/(p − 1)²；M/φ(M) 提供 p \> w、p | N 的因子 p/(p − 1)。乘起来正是 𝔖#sub[w];(N)。

#emph[(iv) 截断误差.]; 𝔖#sub[w];(N)/𝔖(N) = ∏#sub[p\>w, p∤N];(1 − 1/(p − 1)²)#super[−1];。对 p \> w 有 p − 1 ≥ w，所以 Σ#sub[p\>w]; 1/(p − 1)² ≤ Σ#sub[m≥w]; 1/m² ≤ 1/(w − 1)；再用 (1 − x)#super[−1]; ≤ e#super[2x];（0 ≤ x ≤ 1/2）即得。□

== A.5 定理 B 的证明【本文证明】

设 E 成立，即 Î#sub[w(N)];(N) → 0。由定理 A，ψ(R/K) ≤ Î → 0。因为 ψ 连续、只在 1 处为零、且在无穷远处趋于 +∞，所以 R/K → 1。于是

r\*(N) = R·φ(N) = (1 + o(1))·K·φ(N) = (1 + o(1))·𝔖#sub[w];(N)·N/(ln N)²（引理 K）= (1 + o(1))·𝔖(N)·N/(ln N)²（引理 K 的 (iv)，因为 w(N) → ∞）。

最后 r(N) − r\*(N) ∈ {0, 1}，而 𝔖(N)N/(ln N)² → ∞，所以 r(N) 有同样的渐近。□

== A.6 命题 C 的证明【本文证明】

左边两个不等号就是 A.3 的第二、三步。右边：对 b#sub[t]; \> 0 的片，由 A.1 的 χ² 上界，D#sub[t]; ≤ χ²#sub[t];。对 2×2 表，设 δ = a#sub[t]; − b#sub[t];，则四格偏差依次为 δ、−δ、−δ、δ，于是

$ chi_t^2 &= delta^2 (1/(p_t q_t) + 1/(p_t (1-q_t)) + 1/((1-p_t) q_t) + 1/((1-p_t)(1-q_t))) \ &= delta^2/(p_t (1-p_t) q_t (1-q_t)) = (a_t-b_t)^2/(b_t (1-p_t)(1-q_t)). $

（若 p#sub[t]; = 1 或 q#sub[t]; = 1，联合分布与独立分布相同，D#sub[t]; = 0，此片可略去。）b#sub[t]; = 0 的片 D#sub[t]; = 0。乘以 P(t)、求和、除以 K 即得。□

== A.7 命题 D 的证明梗概【条件于猜想 HL-AP】

取 w = w(N)，W ≤ (ln N)³，在 HL-AP 中取 q = W、A = 3。

#emph[好片.]; 对好片 t，HL-AP 给出的计数除以 |Ω#sub[N,t];|（A.4 (i)），得

a#sub[t]; = (1 + o(1))·(W/φ(W))²·∏#sub[p∤W]; β#sub[p];(N)·(M/φ(M))/(ln N)²，

而 A.4 (ii) 给出 b#sub[t]; = p#sub[t]; q#sub[t]; = (1 + o(1))·(W/φ(W))²(M/φ(M))²/(ln N)²。逐个素数比较得

a#sub[t];/b#sub[t]; = (1 + o(1))·∏#sub[p∤W]; β#sub[p];(N)·(φ(M)/M) = (1 + o(1))·∏#sub[p\>w, p∤N];(1 − 1/(p − 1)²) = 1 + ε#sub[t];，

其中 ε#sub[t]; = o(1) + O(1/w)，对 t 一致（用到 p \> w、p | N 时 β#sub[p];(N) = p/(p − 1)）。（HL-AP 计数的 n 不要求与 N 互素，但 n、N − n 都是素数时 gcd(n, N) = 1，除了 N = 2p 时的 n = p，这一项相对可忽略。）又由 A.4 (ii)，p#sub[t];、q#sub[t]; → 0。所以好片对命题 C 上界的贡献至多

(1 + o(1))·max#sub[t]; ε#sub[t];²·(1/K)Σ#sub[t]; P(t) b#sub[t]; ≤ (1 + o(1))·max#sub[t]; ε#sub[t];² → 0。

#emph[坏片.]; 坏片上至少一侧（比如 n 这一侧）的所有点都被某个 p₀ ≤ w 整除，这一侧至多一个素数（即 p₀），所以 p#sub[t]; ≤ 1/|Ω#sub[N,t];|。分两种情形：

- 若 a#sub[t]; = 0：(a#sub[t]; − b#sub[t];)²/b#sub[t]; = b#sub[t]; ≤ p#sub[t]; ≤ 1/|Ω#sub[N,t];|。
- 若 a#sub[t]; \> 0：则 n = p₀ 且 N − p₀ 是素数，所以 a#sub[t]; = p#sub[t]; = 1/|Ω#sub[N,t];|。另一侧不可能也是坏的：否则 N − p₀ 也只能是某个 p₁ ≤ w，N = p₀ + p₁ ≤ 2w，对足够大的 N 不可能。所以另一侧是好的，由 A.4 (ii)，q#sub[t]; ≫ 1/ln N。于是 (a#sub[t]; − b#sub[t];)²/b#sub[t]; ≤ a#sub[t];²/b#sub[t]; + b#sub[t]; = 1/(|Ω#sub[N,t];| q#sub[t];) + b#sub[t]; ≪ ln N/|Ω#sub[N,t];|。

两种情形下都有 (a#sub[t]; − b#sub[t];)²/b#sub[t]; ≪ ln N/|Ω#sub[N,t];|。乘以 P(t) 求和，至多 O(W ln N/φ(N))。由引理 K，K ≥ (1 + o(1))·𝔖#sub[w];(N)/(ln N)² ≥ (1 + o(1))·2C₂/(ln N)²（因为 φ(N) ≤ N，𝔖#sub[w];(N) ≥ 𝔖(N) ≥ 2C₂ ≈ 1.3203），所以除以 K 后至多 O(W(ln N)³/φ(N)) = O(W(ln N)³ ln ln N/N) → 0。另外由 A.4 (ii)，所有片上 p#sub[t];、q#sub[t]; → 0，所以分母里的 (1 − p#sub[t];)(1 − q#sub[t];) 对足够大的 N 不小于 1/4，不影响结论。

所以 Î → 0，即 E 成立。□

（我们称之为“梗概”，是因为 HL-AP 中 o(1) 的一致性要求、以及坏片上 p#sub[t];、q#sub[t]; 不接近 1 的细节，我们只做了上面的简要处理，没有展开成逐行的论证。）

== A.8 稀疏删除集合的证明【本文证明，用到上界筛法】

#strong[用到的定理（上界筛法）.]; 对偶数 N，r(N) ≪ 𝔖(N)·N/(ln N)²，并且 𝔖(N) ≪ ln ln N（例如见 Friedlander 与 Iwaniec，《Opera de Cribro》中的 Selberg 上界筛法）。所以 r(N) ≪ N ln ln N/(ln N)²。

#strong[构造.]; N₁ = 10，N#sub[k+1]; = 2#super[N#sub[k];];（都是偶数）。D#sub[k]; = { q 素数 : N#sub[k];/2 ≤ q \< N#sub[k];，N#sub[k]; − q 是素数 }。A = 素数集 \\ ∪#sub[k]; D#sub[k];。

#strong[(a) N#sub[k]; 不能写成 A 中两数之和.]; 若 N#sub[k]; = p + q，p ≤ q 都是 A 中的素数，则 N#sub[k];/2 ≤ q \< N#sub[k]; 且 N#sub[k]; − q = p 是素数，所以 q ∈ D#sub[k];，矛盾。

#strong[(b) A 和素数一样多.]; 对 x ≥ 10，令 k = max{ j : N#sub[j];/2 ≤ x }。因为 D#sub[j]; ⊂ \[N#sub[j];/2, N#sub[j];)，所以 A 在 \[1, x\] 中缺少的元素都在 D#sub[1]; ∪ … ∪ D#sub[k]; 里。|D#sub[k];| ≤ r(N#sub[k];) ≪ N#sub[k]; ln ln N#sub[k];/(ln N#sub[k];)² ≪ x ln ln x/(ln x)²（因为 N#sub[k]; ≤ 2x，且 y ln ln y/(ln y)² 最终递增）。对 j \< k，|D#sub[j];| ≤ N#sub[j];，而 Σ#sub[j\<k]; N#sub[j]; ≤ 2N#sub[k−1]; ≤ 2 log₂ N#sub[k]; ≤ 2 log₂(2x)。所以

π(x) − π#sub[A];(x) ≪ x ln ln x/(ln x)²，

即 π#sub[A];(x) = π(x)(1 + O(ln ln x/ln x))。对固定的模数 q 和 gcd(a, q) = 1，同理 π#sub[A];(x; q, a) = π(x; q, a)(1 + O#sub[q];(ln ln x/ln x))。

#strong[(c) A 违反熵公设.]; 在第 5.2 节的定义里把“是素数”换成“属于 A”，由定理 A（对任意集合成立）和 (a)，对所有 k 和所有 w，Î#super[A];#sub[w];(N#sub[k];) ≥ 1。所以 A 不满足 E′，更不满足 E。□

== A.9 每个 Î(N) \< 1 都可以有限判定【本文证明】

w(N) = max(1, ⌊log₂⌊log₂ N⌋⌋) 只用整数运算（二进制位数）就能算出。对给定的 N 和 w，所有 P(t)、p#sub[t];、q#sub[t];、a#sub[t];、b#sub[t]; 都是有理数，K 是正有理数（若 K = 0 则 Î = +∞，直接判定）。I 是形如 Σ c#sub[i]; ln r#sub[i]; 的有限和，c#sub[i];、r#sub[i]; 是正有理数，所以 I = ln α，α = ∏ r#sub[i];#super[c#sub[i];]; 是一个正的实代数数。若 I = K，则 α = e#super[K];；但由 Lindemann 定理，非零有理数 K 使 e#super[K]; 是超越数，矛盾。所以 Î(N) ≠ 1，用足够高的精度计算 I 和 K，就能在有限步内判定 Î(N) \< 1 还是 \> 1。因此“对所有偶数 N ≥ N#sub[\*];，Î#sub[w(N)];(N) \< 1”是一个 Π₁ 陈述（形如“对所有 N，某个可判定的性质成立”）。□

#line(length: 100%, stroke: 0.4pt + luma(170))

= 附录 B：Lean 4 形式化

仓库 #raw("lean/"); 目录是一个 Lean 4 项目（Lean 4.37.1，Mathlib v4.37.1）。#raw("lake build"); 通过，#strong[没有 sorry，没有自定义公理];；主要定理只依赖 Lean 的三条标准公理（#raw("propext");、#raw("Classical.choice");、#raw("Quot.sound");）。熵公设在 Lean 里是一个命题，只作为定理的前提出现，从不被证明，这正对应“先验定义”。

#strong[已经由 Lean 检查的：];

- #strong[核心不等式（附录 A.3）：]; 对一切 c \> 0，R·log c + K − c·K ≤ I；由此 K·ψ(R/K) ≤ I，即 Î ≥ ψ(R/K)；没有接触点时 I ≥ K。
- #strong[定理 A（数论形式）：]; 若 K \> 0 且 Î \< 1，则 N = p + q，p、q 是与 N 互素的素数。
- #strong[推论 A′、A″：]; 熵公设推出弱熵公设；弱熵公设推出足够大的偶数都是两素数之和；有效熵公设加上计算验证（作为前提）推出完整的哥德巴赫猜想。
- #strong[定理 B：]; 熵公设推出 R/K → 1；再加上引理 K（作为前提），推出 r#emph[(N) 渐近于 𝔖(N)·N/(ln N)² 这类公式；以及 R·φ(N) = r];(N)。
- #strong[命题 C 的上界：]; 每一片的相对熵不超过 χ² 表达式。

#strong[作为前提写出、没有在 Lean 中检查的：]; 引理 K（需要 Siegel–Walfisz 定理，Mathlib 中没有）；4×10¹⁸ 以内的计算验证。

#strong[没有形式化的：]; 命题 D（HL-AP ⇒ 熵公设）、稀疏删除集合（附录 A.8）、可判定性（附录 A.9）、数值表。

#strong[与正文定义的细微差别：]; Lean 的样本空间取 0 ≤ n \< N 且 gcd(N, n) = 1，N ≥ 2 时与正文相同；正文约定 K = 0 时 Î = +∞，Lean 里除以 0 得 0，所以公设中显式要求 K \> 0；对数用 Mathlib 的 #raw("Real.log");，约定 log 0 = 0，与正文 0·ln 0 = 0 的约定一致。各定理在 Lean 中的名称见 #raw("lean/README.md");。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 附录 C：数值表的计算方法

#raw("paper/compute_info.py"); 用埃拉托斯特尼筛法生成素数表，然后对每个 N 和 w，按第 5.2 节的定义精确计算每片的 P(t)、p#sub[t];、q#sub[t];、a#sub[t];，再算 I、K、Î 和 R/K。运行方式：

```
python3 paper/compute_info.py 1000000 1000002 10000000 30030000
```

在普通笔记本上几十秒内完成。图 1–4 由 #raw("paper/figures/make_figures.py"); 生成。

PDF 由 Typst 排版：#raw("typst compile paper/extremely-stupid-proof.typ");（需要 Noto Serif CJK SC 和 Noto Sans CJK SC 字体）。#raw(".typ"); 文件由 #raw("paper/md2typ.py"); 从本 Markdown 版转换而来。

#line(length: 100%, stroke: 0.4pt + luma(170))

= 参考文献

以下文献的作者、标题、年份和出处都经过网络检索核实。

1. G. H. Hardy, J. E. Littlewood. Some problems of 'Partitio numerorum'; III: On the expression of a number as a sum of primes. #emph[Acta Mathematica]; 44 (1923), 1–70.
2. G. H. Hardy, J. E. Littlewood. Some problems of 'Partitio numerorum' (V): A further contribution to the study of Goldbach's problem. #emph[Proc. London Math. Soc.]; (2) 22 (1924), 46 起.
3. I. M. Vinogradov. Representation of an odd number as a sum of three primes（俄文）. #emph[Doklady Akad. Nauk SSSR]; 15 (1937), 291–294.
4. H. A. Helfgott. Major arcs for Goldbach's problem. arXiv:1305.2897 (2013)；The ternary Goldbach problem. arXiv:1501.05438 (2015).
5. Chen Jingrun（陈景润）. On the representation of a larger even integer as the sum of a prime and the product of at most two primes. #emph[Scientia Sinica]; 16 (1973), 157–176.
6. H. L. Montgomery, R. C. Vaughan. The exceptional set of Goldbach's problem. #emph[Acta Arithmetica]; 27 (1975), 353–370.
7. T. Oliveira e Silva, S. Herzog, S. Pardi. Empirical verification of the even Goldbach conjecture and computation of prime gaps up to 4·10¹⁸. #emph[Mathematics of Computation]; 83 (2014), 2033–2060.
8. E. Bombieri. On the large sieve. #emph[Mathematika]; 12 (1965), 201–225.
9. J. Friedlander, H. Iwaniec. #emph[Opera de Cribro];. AMS Colloquium Publications 57, 2010.
10. J. Friedlander, H. Iwaniec. The polynomial X² + Y⁴ captures its primes. #emph[Annals of Mathematics]; 148 (1998), 945–1040.
11. D. R. Heath-Brown. Primes represented by x³ + 2y³. #emph[Acta Mathematica]; 186 (2001), 1–84.
12. T. Tao. The logarithmically averaged Chowla and Elliott conjectures for two-point correlations. #emph[Forum of Mathematics, Pi]; 4 (2016), e8. arXiv:1509.05422.
13. K. Matomäki, M. Radziwiłł. Multiplicative functions in short intervals. #emph[Annals of Mathematics]; 183 (2016), 1015–1056.
14. B. Green, T. Tao. The primes contain arbitrarily long arithmetic progressions. #emph[Annals of Mathematics]; 167 (2008), 481–547.
15. S. Preobrazhenskiĭ, T. Preobrazhenskaya. Correlations of the Möbius and Liouville functions and the twin prime conjecture. arXiv:1405.0682.
16. D. H. J. Polymath. Variants of the Selberg sieve, and bounded intervals containing many primes. #emph[Research in the Mathematical Sciences]; 1 (2014), article 12.
17. A. O. Bender. Representing an element in F#sub[q];\[t\] as the sum of two irreducibles. #emph[Mathematika]; 60 (2014), 166–182.
18. W. Sawin, M. Shusterman. On the Chowla and twin primes conjectures over F#sub[q];\[T\]. #emph[Annals of Mathematics]; 196 (2022), 457–506.
19. J. Tate. Fourier analysis in number fields and Hecke's zeta-functions（1950 年学位论文）. 收入 J. W. S. Cassels, A. Fröhlich 编, #emph[Algebraic Number Theory];, Academic Press, 1967, 305–347.
20. J.-B. Bost, A. Connes. Hecke algebras, type III factors and phase transitions with spontaneous symmetry breaking in number theory. #emph[Selecta Mathematica (N.S.)]; 1 (1995), no. 3, 411–457.
21. A. Connes, C. Consani. The Arithmetic Site. #emph[C. R. Math. Acad. Sci. Paris]; 352 (2014), 971–975.
22. J. Borger. Λ-rings and the field with one element. arXiv:0906.3146 (2009).
23. A. Granville. Harald Cramér and the distribution of prime numbers. #emph[Scandinavian Actuarial Journal]; 1995, no. 1, 12–28.
24. H. Maier. Primes in short intervals. #emph[Michigan Math. J.]; 32 (1985), 221–225.
25. H. Davenport. #emph[Multiplicative Number Theory];, 3rd ed. Graduate Texts in Mathematics 74, Springer, 2000.
26. T. M. Cover, J. A. Thomas. #emph[Elements of Information Theory];, 2nd ed. Wiley, 2006.
27. Lean FRO 与 Mathlib Initiative 关于黎曼猜想形式证明的联合声明（2026-11-21），leanprover-community 博客。
28. G. Pólya. Heuristic reasoning in the theory of numbers. #emph[The American Mathematical Monthly]; 66 (1959), no. 5, 375–384.
29. N. G. Chudakov. On the Goldbach problem. #emph[Doklady Akad. Nauk SSSR]; 17 (1937), 335–338.
30. J. G. van der Corput. Sur l'hypothèse de Goldbach pour presque tous les nombres pairs. #emph[Acta Arithmetica]; 2 (1937), 266–290.
31. T. Estermann. On Goldbach's problem: proof that almost all even positive integers are sums of two primes. #emph[Proc. London Math. Soc.]; (2) 44 (1938), 307–314.
32. K. Matomäki, M. Radziwiłł, T. Tao. Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges. #emph[Proc. London Math. Soc.];（DOI 10.1112/plms.12181）. arXiv:1707.01315.
33. W. Banks, K. Ford, T. Tao. Large prime gaps and probabilistic models. arXiv:1908.08613.
34. I. Kontoyiannis. Some information-theoretic computations related to the distribution of prime numbers. arXiv:0710.4076 (2007).

