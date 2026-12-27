#import "academic-template.typ": *

#show: academic-paper.with(
  title-en: [An Extremely Stupid Conditional Proof of the Goldbach Conjecture with Large Language Models],
  title-zh: [一个借助多个大语言模型完成的、极其愚蠢的哥德巴赫猜想条件证明],
  subtitle-en: [A Local–Global Residual Entropy Postulate, Its Relaxation Coordinate System, and the Spectrum of Additive–Multiplicative Conjectures],
  subtitle: [局部–整体剩余熵公设、放宽坐标系与加乘耦合猜想谱系],
  short-title: [局部–整体剩余熵公设、放宽坐标系与加乘耦合猜想谱系],
  author: [林懿伦],
  author-note: [本文由作者与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini 及豆包手机 App）借助协同工具 #link("https://github.com/Hyprial/mobe/")[mobe] 等协作完成（见附录 F）。源码与 Lean 4 形式化见 #link("https://github.com/allenwoods/goldbach-conjecture")[github.com/allenwoods/goldbach-conjecture]。],
  date: [2026 年 12 月 27 日],
  msc: [11P32, 94A17, 11N36, 03F30],
  abstract-zh: [
    二元哥德巴赫猜想断言每个大于 $2$ 的偶数均可表示为两个素数之和。传统算术将乘法定义为重复加法的“扁平视角”遮蔽了加乘关系的本质：Presburger 算术 $(NN, +)$ 与 Skolem 算术 $(NN, times)$ 各自可判定，而叠加后的 $(NN, +, times)$ 不可判定。本文提出#strong[局部–整体剩余熵公设]。在模 $W = product_(p <= w) p$（$w(N) = max(1, floor(log_2 floor(log_2 N)))$）的约化余数分片下，设反射 $n mapsto N - n$ 两侧素性变量的条件互信息经局部独立预测接触率 $K_w (N)$ 归一化后随偶数 $N -> infinity$ 趋于 $0$。则每个充分大的偶数均有哥德巴赫表示。对平移构型 $(n,n+2)$，若另假设相应归一化相对熵趋于零且预测计数趋于无穷，则孪生素数有无穷多对。两者共用同一信息论下界。本文#strong[不]宣称无条件证明哥德巴赫猜想。

    本文的主要结果包含三部分：（1）#strong[条件推演与极小化]：借助数据处理不等式、凸函数 $psi(x) = x ln x - x + 1$ 及 Jensen 不等式，证得 $hat(I)_w (N) >= psi(R(N) / K_w (N))$（定理 A）；进而 $hat(I)_w (N) < 1$ 推出 $N$ 为两互素素数之和，$hat(I)_(w(N)) (N) -> 0$ 结合 Siegel–Walfisz 定理推出二元 Hardy–Littlewood 渐近公式（定理 B），而余数类上一致形式的 Hardy–Littlewood 猜想（HL-AP）反向推出熵公设（命题 D）。通过引入单侧接触亏损散度 $hat(I)_w^(-) (N)$ 与无分片空间 $w = 1$，我们严格剥离了多余的上界约束与余数分片，证明单侧判据与存在两个不同素数的表示逐点等价（命题 E）。（2）#strong[四维放宽坐标系]：以熵公设为原点，将既有解析数论结果统一映射至四个放宽维度（平均化或增加自由变量、放宽目标集合、仅控制单侧边际分布、更换底层空间），并以稀疏删除集合、低次函数域反例及 Selberg 奇偶伪权重刻画各维度的障碍边界。（3）#strong[一般耦合公设族与形式化验证]：将镜像构型推广至任意 $k$ 分量算术构型 $cal(L) = (L_1, dots, L_k)$，证得广义存在性定理（定理 A\*）与 $2 times 2$ 相对熵链式分解，将孪生素数、$k$ 元组与 Bateman–Horn 猜想纳入同一 $Pi_3$ 公设树。核心定理 A、定理 A\*、定理 B（以引理 K 为显式前提）、命题 C 单片上界及命题 E 均已在 Lean 4.37.1（Mathlib v4.37.1）中通过形式化验证，不含 `sorry` 或自定义公理。
  ],
  keywords-zh: [哥德巴赫猜想；条件互信息；奇偶障碍；Hardy–Littlewood 猜想；加乘耦合；Lean 4 形式化],
  abstract-en: [
    The binary Goldbach conjecture asserts that every even integer $N > 2$ is the sum of two primes. Classical arithmetic's "flat" definition of multiplication as iterated addition obscures the essence of additive–multiplicative coupling: Presburger arithmetic $(NN, +)$ and Skolem arithmetic $(NN, times)$ are each decidable, whereas $(NN, +, times)$ is undecidable. We propose a #emph[local–global residual entropy postulate]. On $Omega_N = \{1 <= n <= N - 1 : gcd(n, N) = 1\}$ partitioned modulo $W = product_(p <= w) p$ ($w(N) = max(1, floor(log_2 floor(log_2 N)))$), assume that the conditional mutual information of the primality indicators for $n$ and $N-n$, divided by $K_w (N)$, vanishes as even $N -> infinity$. This yields Goldbach representations for all sufficiently large even integers. For $(n,n+2)$, a separate vanishing normalized divergence assumption and a divergent predicted count yield infinitely many twin primes. Both deductions use the same lower bound. We make no claim of an unconditional proof.

    Our main results are threefold. First, using the data processing inequality, the strictly convex function $psi(x) = x ln x - x + 1$, and Jensen's inequality, we prove $hat(I)_w (N) >= psi(R(N)/K_w (N))$ (Theorem A): hence $hat(I)_w (N) < 1$ implies a Goldbach representation, $hat(I)_(w(N)) (N) -> 0$ together with the Siegel–Walfisz theorem implies the binary Hardy–Littlewood asymptotic formula (Theorem B), and a uniform Hardy–Littlewood conjecture in arithmetic progressions (HL-AP) implies the postulate (Proposition D). Introducing the one-sided deficiency divergence $hat(I)_w^(-) (N)$ and setting $w = 1$, we remove all redundant upper-bound and conditioning assumptions and show that the minimal core $psi^-(R(N)/K_1 (N)) < 1$ is equivalent to a representation by two distinct primes (Proposition E). Second, taking the postulate as the origin, we organize classical analytic results along four relaxation axes and delimit each axis via explicit counterexamples (sparse deletion sets, $t^2 + t$ in $FF_2 [t]$, and Selberg parity weights). Third, we generalize the mirror configuration to arbitrary $k$-tuple configurations $cal(L)$, proving Theorem A#super[\*] and a conditional KL chain decomposition, thereby embedding Goldbach, twin primes, $k$-tuples, and Bateman–Horn into a unified $Pi_3$ postulate tree. All core results—Theorems A, A#super[\*], B (conditional on Lemma K), the cellwise bound of Proposition C, and Proposition E—are machine-verified in Lean 4.37.1 with Mathlib v4.37.1 without `sorry` or custom axioms.
  ],
  keywords-en: [Goldbach conjecture, conditional mutual information, parity barrier, Hardy–Littlewood conjecture, additive–multiplicative coupling, Lean 4 formalization],
)

= 引言 <sec:intro>

== 问题背景与研究定位

1742 年，Goldbach 提出如下猜想：每个大于 $2$ 的偶数均可表示为两个素数之和。迄今为止，围绕该问题已建立若干里程碑式结果：
- #strong[三元哥德巴赫定理：] Vinogradov（1937）[3] 证明了充分大的奇数可表为三个素数之和；Helfgott（2013–2015）[4] 将门槛推至全部大于 $5$ 的奇数。
- #strong[陈氏定理（“$1 + 2$”）：] 陈景润（1973）[5] 证明了充分大的偶数可表为一个素数与一个至多两素数乘积（即素数或半素数）之和。
- #strong[例外集估计：] Chudakov、van der Corput 与 Estermann（1937–1938）[29–31] 独立证明了几乎所有偶数均满足猜想；Montgomery 与 Vaughan（1975）[6] 进一步将不超过 $X$ 的可能例外偶数个数压至 $O(X^(1 - delta))$（对某绝对常数 $delta > 0$）。
- #strong[数值验证：] Oliveira e Silva、Herzog 与 Pardi（2014）[7] 将二元哥德巴赫猜想验证至 $4 times 10^(18)$。

在定量层面，Hardy 与 Littlewood（1923）[1] 猜想，偶数 $N$ 的有序两素数表示数 $r(N) = \#\{p + q = N : p, q "为素数"\}$ 满足渐近公式
$ r(N) = (1 + o(1)) frak(S)(N) N / (ln N)^2, $ <eq:hl>
其中#strong[奇异级数]（singular series）仅依赖 $N$ 的素因子：
$ frak(S)(N) = product_(p divides.not N) (1 - 1 / (p - 1)^2) product_(p divides N) p / (p - 1). $ <eq:singular>
易知 $frak(S)(N) >= 2 C_2 approx 1.3203$（其中 $C_2 = product_(p >= 3) (1 - (p - 1)^(-2)) approx 0.66016$ 为孪生素数常数），故若 @eq:hl 成立，则充分大的偶数必满足二元哥德巴赫猜想。

本文并不宣称无条件证明二元哥德巴赫猜想，也不主张该猜想独立于皮亚诺算术（PA）。标题中的“极其愚蠢”（extremely stupid）具有明确的方法论含义：从本文提出的先验公设推导出哥德巴赫猜想仅需三条初等的信息论不等式，且论证对任意整数子集皆成立；真正的分析困难——在缺乏平均自由度的前提下跨越 Selberg 奇偶障碍——被完全封装在公设本身之中。因此，本文的核心价值并非“绕过困难”，而是#emph[精确量化困难的强度]、#emph[揭示既有工作的放宽坐标]，以及#emph[刻画二元哥德巴赫在更一般加乘耦合公设谱系中的逻辑位置]。

== 加法与乘法观测的条件独立性原理

本文的理论动机源于加法结构与乘法结构之间的张力。在一阶模型论中，这一张力体现为清晰的可判定性二分：仅含加法的 Presburger 算术 $(NN, +)$ 是完备且可判定的（Presburger 1929 [46]）；仅含乘法的 Skolem 算术 $(NN, times)$ 同样可判定（Mostowski 1952 [47]）；然而一旦将两种运算叠加于同一论域，$(NN, +, times)$ 的一阶理论便不可判定，且不能被任何递归公理化系统完全刻画（Gödel 1931 [48]；Tarski、Mostowski 与 Robinson 1953 [49]）。值得注意的是，“$x$ 是素数”在 $(NN, times)$ 中可定义，而在 $(NN, +)$ 中不可定义（因 Presburger 可定义集均为最终周期集）。二元哥德巴赫猜想恰恰同时涉及两者：在加法拆分 $N = n + (N - n)$ 下询问两侧元素的乘法属性（素性）。

从更本质的视角看，传统皮亚诺式算术把加法（$+1$ 递推）置于主角位置而将乘法定义为重复加法，这种“扁平视角”遮蔽了加乘关系的几何本质，使人难以看清既有算术公理究竟是否锁死了加法平移与乘法伸缩的相对位置。本文的核心观点是，扣除局部同余结构后，可以用同一信息论不等式研究反射与平移。#strong[两者所需的熵估计分别属于不同构型。] 镜像公设给出充分大偶数的表示，完整结论还需要有效起点与有限验证。平移公设结合预测计数增长则给出孪生素数的无穷性。以下是两种构型共用的直观原则。

#postulate(num: "0", title: "简单版加乘耦合原则")[
  平移 $n mapsto n + h$ 与反射 $n mapsto N - n$ 不传递额外的乘法信息，模小素数的余数结构所能揭示的部分除外。
]

需要强调的是，该原则绝非断言“加法不影响乘法”——例如知道 $7$ 为素数仍可推出 $7 + 2 = 9$ 为奇数且不被 $7$ 整除——而是断言：在剥离素数的两个已知宏观规律，即#strong[尺度密度]（素数定理给出的 $1 / ln n$ 稀疏率）与#strong[局部同余]（避开小素数整除）之后，加法操作本身不再残留可预测素性的统计记忆。我们将上述原则在偶数 $N$ 的反射对合 $n mapsto N - n$ 上精确化为可计算的信息论公设（第 @sec:entropy 节），并在第 @sec:general 节推广至一般的 $k$ 分量算术构型族。同时须明确：本文将其作为施加于整数集的一条#emph[单向先验公设]，而不反向声称“剩余信息趋于零”构成整数集的充要定义。

== 主要贡献、命题边界与论文结构

@fig:overview 概括了全文的逻辑骨架：左面板展示从一般加乘耦合公设族出发的公设树，熵公设 $E$ 为其镜像分支，该分支可推出充分大偶数的哥德巴赫表示；右面板展示以熵公设为原点的四维放宽坐标系及其反例边界。

#figure(
  image("figures/fig0-overview.svg", width: 98%),
  caption: [全文结构总览。(a) 公设树：以一般加乘耦合公设族 $\{P_(cal(L))\}$ 为根节点，熵公设 $E$ 为镜像实例，有效公设结合有限验证推出二元哥德巴赫猜想；(b) 四维放宽坐标系：既有解析数论结果均相对于原点沿至少一个维度放松要求。],
) <fig:overview>

本文的三条核心贡献如下：
1. #strong[镜像剩余熵公设（第 @sec:entropy 节）：] 在剔除整除死区的约化样本空间 $Omega_N$ 上，以模 $W = product_(p <= w(N)) p$ 的条件互信息除以局部独立预测接触率 $K_w (N)$，定义归一化剩余信息量 $hat(I)_w (N)$，并区分渐近形式 $E$、弱形式 $E'$ 与有效形式 $E_("eff")$。
2. #strong[条件推演、精确分解与强度极小化（第 @sec:results 节）：] 证明定理 A、推论 A′/A″、定理 B、命题 C/C′ 与命题 E，给出命题 D 的证明梗概，区分 $hat(I)_w (N) -> 0$ 与总配对数渐近、跨余数轨道分配、HL-AP 猜想以及哥德巴赫表示之间的蕴含关系。
3. #strong[统一放宽坐标系、无条件平均界与公设族扩展（第 @sec:compass–@sec:general 节）：] 建立以熵公设为原点的四维放宽图谱及二维投影（平均自由度 × 奇偶容忍度），利用三类反例检验每条坐标轴的障碍边界；借助 Salmensuu 定理 1.4 建立方向一上的无条件“几乎所有偶数”剩余熵渐近（命题 F）；进而将熵公设嵌入一般加乘耦合公设族 $P_(cal(L))$，建立广义存在性定理 A\* 并分析其算术量词层级。

为严格区分已证定理、先验公设、文献猜想与哲学推测，@tab:scope 汇总了全文主要命题的逻辑状态与 Lean 4 形式化覆盖情况。

#figure(
  caption: [本文主要命题的逻辑状态与形式化验证范围。],
  booktabs-table(
    columns: (2.35fr, 1.5fr, 1.35fr),
    header: ([命题或结论], [逻辑性质], [Lean 4 检查]),
    [二元哥德巴赫猜想本身], [未证明（开放问题）], [—],
    [核心下界 $hat(I)_w (N) >= psi(R \/ K_w)$ 与定理 A；推论 A′、A″], [本文证明（对任意集合成立）], [`Basic.lean` 通过],
    [熵公设 $E$ ⇒ 二元 Hardy–Littlewood 公式（定理 B）], [本文证明（另用 Siegel–Walfisz）], [`Basic.lean`（引理 K 为前提）],
    [卡方夹逼上界（命题 C）], [本文证明], [`Basic.lean`（单片形式）],
    [总量–分布精确分解与二元逆向充要条件（命题 C′）], [本文证明（含有限集 Pinsker）], [`Decomp.lean` 通过],
    [HL-AP 猜想 ⇒ 熵公设 $E$（命题 D）], [本文证明梗概（条件于猜想）], [未形式化],
    [公设三步极小化与等价核（命题 E）], [本文证明], [`Slim.lean` 通过],
    [几乎所有偶数无条件熵渐近（命题 F）], [本文证明（依赖 [78, 79]）], [未形式化],
    [一般构型下界与存在性（定理 A\*）及 $2 times 2$ 链式分解], [本文证明], [`General.lean` 通过],
    [局部–整体剩余熵公设（$E, E', E_("eff")$）与耦合公设族 $P_(cal(L))$], [先验公设（未证明）], [仅作为定理前提],
    [四维放宽坐标系与一般公设树], [概念构造与文献梳理], [—],
    [所选四个偶数的剩余信息与置换校准；Ulam 螺旋二次多项式检验], [有限数值事实（非证明）], [脚本可复现],
  ),
) <tab:scope>

全文其余部分安排如下：第 @sec:geometry 节引入覆盖塔、反射对合、Liouville 奇偶性与余数通道内的反相关错位构型；第 @sec:entropy 节给出熵公设的严格定义及数值特征；第 @sec:results 节陈述主要定理、证明框架与公设极小化；第 @sec:compass 节建立四维放宽坐标系与三类反例检验；第 @sec:general 节将框架推广至一般加乘耦合公设族并讨论算术量词层级；第 @sec:discussion 节总结方法局限并致谢。后记围绕“提供新思考维度与数形结合的人机协同”及“离散可数性的低维投影”给出独立的方法论与哲学注记。全部详细证明、反例构造、分析数论文献评述、Lean 4 审计表、数值计算方法、多模型协作记录、面向非数学专业读者的通俗导读（TL;DR）与核心概念释义，以及将加乘独立或哥德巴赫猜想证为相对独立公设的三步模型论路线图分别列于附录 A–H（非数学背景读者可先行阅读 @app:tldr，再按需回看正文）。

= 局部–整体几何动机与筛法奇偶障碍 <sec:geometry>

== 有限覆盖塔、射影极限与阿代尔视角

为了将加法与乘法置于同一几何背景中理解，可借用经典的覆盖空间与射影极限图像（@fig:tower）。从圆周 $S^1$ 出发，对每个正整数 $m >= 1$ 存在标准的 $m$ 重覆盖映射 $S^1 -> S^1, z mapsto z^m$；这些覆盖按整除关系构成逆向系统，其射影极限形成一个一维螺线管（solenoid）
$ cal(S) = lim_(arrow.l m) S^1, $
该空间沿切向局部同胚于实直线 $RR$（连续阿基米德方向），其横截面同胚于射影有限完备化 $hat(ZZ) = lim_(arrow.l m) ZZ \/ m ZZ tilde.equiv product_p ZZ_p$（非阿基米德 $p$-adic 分叉方向）。这一框架正是 Tate 论文（1950）[19] 中阿代尔环 $AA_QQ$ 的几何原型。

#figure(
  image("figures/fig1-tower.svg", width: 82%),
  caption: [圆周覆盖塔及其射影极限（螺线管）。底层为圆周 $S^1$，各层按整除关系复合，素数对应不可分解的覆盖，模 $m$ 余数对应第 $m$ 层纤维中的位置。],
) <fig:tower>

在此空间词典下，常规算术概念与拓扑/几何对象之间建立如下对应：整数对应圆周闭合路径的绕数（$pi_1 (S^1) tilde.equiv ZZ$）；加法对应路径首尾相接（平移）；乘法对应覆盖映射的复合；素数对应不可拆分为两个非平凡覆盖复合的素重覆盖；模 $m$ 同余类则对应点在第 $m$ 层覆盖纤维上的位置。需要指出的是，本文后续定理并不依赖螺线管或阿代尔上的深层调和分析结论（相关构造见附录 C.8），该图像的作用在于清晰区分“可由乘积对称性计算的局部结构”与“必须额外假设的全局耦合”。

== 反射对合、约化样本空间与局部独立预测

给定偶数 $N$，定义整数轴上的反射对合 $sigma_N (n) = N - n$。二元哥德巴赫表示恰对应 $n$ 与 $sigma_N (n)$ 同时落入素数集的位置，即 @fig:mirror 中的#strong[接触点]（contact point）。

#figure(
  image("figures/fig2-mirror.svg", width: 92%),
  caption: [偶数 $N = 50$ 下的反射对合与接触点示意。上、下两轨分别标记 $n$ 与 $N - n$ 中的素数；浅色带表示模 $W = 30$ 互素邻域；绿框标出两侧同时为素数的接触点。],
) <fig:mirror>

由于单个素数在局部拓扑下没有正测度，我们固定截断分辨率 $w >= 1$，令 $W = product_(p <= w) p$，先考虑模 $W$ 互素的“加粗邻域”。在局部–整体原理（local–global principle）视角下，各素数方向近似独立：对于 $p divides.not N$，$n$ 与 $N - n$ 均不被 $p$ 整除的条件在模 $p$ 余数中排除了 $2$ 类，保留比例为 $(p - 2)/p$；对于 $p divides N$，两条件重合，仅排除 $1$ 类，保留比例为 $(p - 1)/p$。将各素数方向上的局部因子与独立素数密度 $(1 \/ ln N)^2$ 相乘并相对完全无约束的独立概率归一化，即得 @eq:singular 中的奇异级数 $frak(S)(N)$（严格渐近计算见附录 A.4 引理 K）。

特别地，对于整除 $N$ 的素数 $p$，同余类 $n equiv 0 (op("mod") p)$ 在反射 $sigma_N$ 下映到自身，其中除可能的 $N = 2p$ 情形（$n = p$）外不含任何素数对。我们在第 @sec:entropy 节的定义中通过限定 $gcd(n, N) = 1$ 直接剔除这些平凡的整除死区。

== Liouville 奇偶性与 Selberg 筛法障碍

为直观呈现筛法方法的固有局限，定义 Liouville 函数 $lambda(n) = (-1)^(Omega(n))$，其中 $Omega(n)$ 为计重数的素因子个数。@fig:colour 上轨用红色标记 $lambda(n) = -1$（奇数个素因子，所有素数均属此类），用蓝色标记 $lambda(n) = +1$（偶数个素因子）；下轨则显示模 $W = 30$ 的余数投影——这正是只读取同余片计数的纯筛法所能分辨的信息。

#figure(
  image("figures/fig3-colour.svg", width: 92%),
  caption: [Liouville 奇偶性 $lambda(n) = (-1)^(Omega(n))$ 与模 $30$ 余数投影对比。素数全部位于 $lambda(n) = -1$ 层，而余数投影无法区分奇偶两层。],
) <fig:colour>

Selberg 发现的#strong[奇偶现象]（系统论述见 Friedlander 与 Iwaniec [9]）表明：存在如 $a_n = 1 + lambda(n)$ 的非负权重序列，它在模 $d <= x^nu$（任意 $nu < 1$）的算术级数分布主项与误差控制上与素数权重高度一致，却完全支撑于 $lambda(n) = +1$（偶数个素因子）之上，不含任何素数。由此，#emph[任何仅依赖余数投影、无法区分 $lambda(n) = plus.minus 1$ 的论证，都无法在逻辑上证明某个目标集合中必然含有素数]。这正是著名的#strong[奇偶障碍]（parity barrier）。局部接触面 $K_w (N)$ 能够准确预测奇异级数的主项，却无法独立排除“预测兑现为全由合数组成”的可能。

== 余数通道内的边际约束与反相关错位构型

将约化样本空间绘制在二维平面上可以进一步剥离“可证对称”与“待证耦合”的界限（@fig:zipper，以 $N = 160, W = 6$ 为例）：横轴为余数通道 $t op("mod") W$，纵轴为高度 $0 <= n <= N$，中线 $n = N/2$ 为反射折痕。

#figure(
  image("figures/fig5-zipper.svg", width: 98%),
  caption: [模 $W=6$ 的反射通道。(a)(b) 对 $N=160$，展示局部同余筛选与高度阈值。(c) 改取 $N=1264$，比较同一余数类中真实素数与固定两侧标记数的人工重排。],
) <fig:zipper>

这一二维分解揭示了三个截然不同的层次：
1. #strong[通道层（乘积面积可乘，无需公设）：] 对 $N = 160, W = 6$，暂不计小素数本身（如 $160=3+157$），通道 $t in \{0, 2, 3, 4\}$ 因被 $2$ 或 $3$ 整除构成死区，$t = 1$ 经反射映入死区 $t = 3$，仅 $t = 5$ 自反存活（@fig:zipper(a)）。当分辨率引入更高素数 $p = 7$ 时，该通道等分为 $7$ 条子通道并保留 $5$ 条，接触面积乘以 $5/7$。在这一层，“新增一层余数不产生额外关联”是有限乘积空间（中国剩余定理）上的平凡几何事实。
2. #strong[高度截断层（阿基米德与 $p$-adic 耦合）：] 素性并非纯粹的无穷余数条件（若要求 $n$ 对一切素数 $p$ 均满足 $n equiv.not 0 (op("mod") p)$，则连素数本身亦被筛除），而是将余数条件与高度绑定为“不被任何 $p <= sqrt(n)$ 整除”。因此，在通道 $t = 5$ 内，一旦越过阈值 $7^2 = 49$（@fig:zipper(b)），素数（$lambda = -1$）与半素数 $77 = 7 times 11, 119 = 7 times 17, 143 = 11 times 13$（$lambda = +1$）便混合居于同一通道中，在低分辨率余数投影下投下完全相同的影子。
3. #strong[对折配对层（固定边际）：] 对 $N=160$，将约化样本中 $t=5$ 的通道对折，$10$ 个位置的两侧分别有 $9$ 和 $8$ 个素数，至少重合 $9+8-10=7$ 对，无法在固定边际下消除全部接触。故 @fig:zipper(c) 改取 $N=1264$，仍有 $W=6$。按 $n<632$、$gcd(n,1264)=1$ 且 $n equiv 5 space (op("mod") 6)$ 枚举 $104$ 个位置。两侧分别有 $58$ 和 $46$ 个素数，重合 $26$ 对。保持小数侧不动，将大数侧标记移到小数侧未标记的全部位置，重合即为零。该片计入两个方向后，按 $(11,10,01,00)$ 排列的四格频数从 $(52,52,52,52)$ 变为 $(0,104,104,0)$，互信息从 $0$ 变为 $ln 2$。重排只作用于标签，展示相同边际下可能的联合分布。

综上所述，可由对称性与已知分布定理控制的部分仅限于#emph[通道面积]与#emph[单侧边际比例]（$p_t, q_t$）；真正无法由现有工具排除、因而必须写入公设的，仅仅是反射对折下的#strong[联合配对规则]（$a_t$ 是否与 $b_t = p_t q_t$ 相容）。关于该二维图像与陈景润定理及纯筛法极限的详尽比较见附录 B.4。

= 镜像条件互信息与局部–整体熵公设 <sec:entropy>

== 约化样本空间与模 $W$ 条件互信息

按第 @sec:geometry 节的分析，我们在排除整除死区的有限样本空间上，用条件互信息严格度量“在给定模 $W$ 余数位置后，$n$ 的素性还能提供多少关于 $N - n$ 素性的额外信息”。

#definition(num: "3.1", title: "约化样本空间与分片随机变量")[
  固定偶数 $N >= 6$ 与整数分辨率 $w >= 1$。令
  $ W = product_(p <= w) p $
  （约定 $w < 2$ 时 $W = 1$）。定义剔除整除死区的约化样本空间
  $ Omega_N = \{ n in NN : 1 <= n <= N - 1, gcd(n, N) = 1 \}, $
  并在 $Omega_N$ 上赋予均匀概率测度 $P$，其元素个数为欧拉函数 $phi(N) = |Omega_N|$。定义三个随机变量：
  $ xi = bb(1)[n "为素数"], quad eta = bb(1)[N - n "为素数"], quad tau = n op("mod") W. $
  对每个余数 $t in \{0, dots, W - 1\}$，记 $P(t) = PP(tau = t)$，并对非空分片 $Omega_(N,t) = \{n in Omega_N : n equiv t (op("mod") W)\}$ 定义条件边际与联合接触概率：
  $ p_t = PP(xi = 1 | tau = t), quad q_t = PP(eta = 1 | tau = t), quad a_t = PP(xi = eta = 1 | tau = t), quad b_t = p_t q_t. $
]

#definition(num: "3.2", title: "接触率与归一化剩余信息量")[
  在定义 3.1 的设定下，定义#strong[预测接触率]（局部独立预测）、#strong[实际接触率]与#strong[剩余信息量]（均采用自然对数）分别为
  $ K_w (N) = sum_t P(t) b_t, quad R(N) = sum_t P(t) a_t = (r^*(N)) / (phi(N)), quad I_w (N) = I(xi; eta | tau), $
  其中 $r^*(N)$ 为满足 $gcd(n, N) = 1$ 且 $n, N - n$ 同为素数的 $n$ 之个数，条件互信息定义为
  $ I(xi; eta | tau) = sum_t P(t) D(P_((xi, eta) | t) || P_(xi | t) times.o P_(eta | t)). $
  进一步定义#strong[归一化剩余信息量]
  $ hat(I)_w (N) = cases((I_w (N)) / (K_w (N)) & "若" K_w (N) > 0, +infinity & "若" K_w (N) = 0). $
]

#remark(title: "关于 r*(N) 与 r(N) 及小偶数边界")[
  记 $r(N)$ 为所有两素数有序表示 $p + q = N$ 的个数，则 $r(N) - r^*(N) in \{0, 1\}$，仅当 $N = 2p$ 时 $p + p$ 因 $gcd(p, N) = p > 1$ 被排除出 $Omega_N$。例如在 $N = 6$ 时，$Omega_6 = \{1, 5\}$，唯一表示 $3 + 3$ 不在 $Omega_6$ 内，导致 $r^*(6) = 0$ 且 $hat(I)_1 (6) = 4 ln 2 > 1$。因此下文对偶数一般要求 $N >= 6$（而命题 E 在 $w = 1$ 下只需 $N >= 3$）。
]

== 归一化剩余信息与熵公设

引入归一化因子 $K_w (N)$ 是至关重要的：由于两素数同时出现的概率处于 $(ln N)^(-2)$ 量级，未归一化的原始互信息 $I_w (N)$ 本身随 $N$ 衰减至 $0$，不具备非平凡约束力。以 $K_w (N)$ 归一化后，后文定理 A 表明“无接触点”（$R(N) = 0$）必然付出 $hat(I)_w (N) >= 1$ 的下界代价，从而确立了尺度无关的自然阈值 $1$。

在分辨率 $w = w(N)$ 的选择上，需要兼顾两个方向的要求：$w(N) -> infinity$ 以便逐步剥离所有固定素数层的局部同余相关性；同时增长须足够缓慢，确保每个非空分片 $Omega_(N,t)$ 内保持充裕的样本量，避免有限样本涨落被误计为互信息。本文选取如下显式可计算函数：
$ w(N) = max(1, floor(log_2 floor(log_2 N))), quad W(N) = product_(p <= w(N)) p. $
该函数仅依赖 $N$ 的二进制位长计算两次取整。易知对充分大的 $N$，有 $W(N) < 4^(w(N)) <= (log_2 N)^2 <= (ln N)^3$，恰好落入 Siegel–Walfisz 定理的适用模数范围 $q <= (ln N)^A$ 内。具体门槛上：当 $10^6 <= N <= 3 times 10^7$ 时 $w(N) = 4$（$W = 6$）；从 $N >= 2^(32)$ 起 $w(N) = 5$ 纳入素数 $5$（$W = 30$）；至 $N >= 2^(128)$ 起 $w(N) = 7$ 纳入素数 $7$（$W = 210$）；而在已知计算验证上限 $N = 4 times 10^(18)$ 处，$w(N) = 5$（$W = 30$）。

#postulate(num: "1", title: "局部–整体剩余熵公设")[
  取 $w(N) = max(1, floor(log_2 floor(log_2 N)))$，在偶数 $N >= 6$ 上考虑如下三种逐次减弱的先验公设：
  - #strong[渐近熵公设（$E$）：] 当偶数 $N -> infinity$ 时，$lim_(N -> infinity) hat(I)_(w(N)) (N) = 0$。
  - #strong[弱熵公设（$E'$）：] 存在常数 $N_*$，使得对所有偶数 $N >= N_*$，均有 $hat(I)_(w(N)) (N) < 1$。
  - #strong[有效熵公设（$E_("eff")$）：] 弱熵公设 $E'$ 成立，且阈值满足 $N_* <= 4 times 10^(18)$。
]

显然有 $E ==> E' <== E_("eff")$。由附录 A.9 的 Lindemann 超越性论证，对任意给定偶数 $N$，不等式 $hat(I)_(w(N)) (N) < 1$ 可在有限步内算法判定，因此 $E_("eff")$ 具有逐点可检验性。下文将这套结合覆盖塔投影、反射对合与 KL/Rényi 剩余散度的统一框架简称为#strong[剩余熵几何]（#emph[Residual Entropy Geometry]，“局部–整体剩余熵几何”之简称；此处“几何”专指离散对合、同余纤维与信息散度构成的结构舞台，而非黎曼曲率流形或算术张量几何）。与随机素数模型相比，Cramér 的独立伯努利模型因忽略小素数整除而与短区间分布相悖（Maier 1985 [24]），而 Granville（1995）[23] 提出的修正模型先纳入小素数同余结构再施加独立性；熵公设 $E$ 正是该修正模型在反射对合 $n mapsto N - n$ 上的信息论表述。

== 经验数值特征与偏差–方差权衡

使用脚本 `paper/compute_info.py`（依赖 `numpy`），我们在若干代表性偶数上精确计算了 $hat(I)_w (N)$ 与比值 $R(N) / K_w (N)$，结果摘录于 @tab:empirical-main（涵盖 $w = 1, 3, 5, 7, 11, 13$ 的完整数值表见附录 E）。

#figure(
  caption: [若干偶数上归一化剩余信息量 $hat(I)_w (N)$ 的精确计算结果（$10^6 <= N <= 3 times 10^7$ 时 $w(N) = 4, W = 6$）。],
  booktabs-table(
    columns: (1.2fr, 1.3fr, 1.3fr, 1.1fr, 1.0fr),
    align: (right, right, right, right, right),
    header: ([偶数 $N$], [$hat(I)_1 (N)$（$W=1$）], [$hat(I)_(w(N)) (N)$（$W=6$）], [$R \/ K$（$W=6$）], [$r^*(N)$]),
    [$1\,000\,000$], [$0.0738$], [$0.0044$], [$0.934$], [$10\,804$],
    [$1\,000\,002$], [$0.0111$], [$0.0111$], [$0.887$], [$16\,400$],
    [$10\,000\,000$], [$0.0683$], [$0.0036$], [$0.937$], [$77\,614$],
    [$30\,030\,000$], [$0.00043$], [$0.00043$], [$0.980$], [$588\,532$],
  ),
) <tab:empirical-main>

当 $3 divides.not N$（如 $10^6$ 与 $10^7$）时，将分辨率提升至 $W = 6$ 使剩余信息量由约 $0.07$ 骤降至约 $0.004$，被消除的正是奇异级数中素数 $3$ 的局部因子；而当 $3 divides N$（如 $1\,000\,002$ 与 $30\,030\,000$）时，模 $3$ 通道已作为死区从 $Omega_N$ 中移除，故 $W = 1$ 与 $W = 6$ 两列数值一致。附录 E 的完整表格同时展示了典型的“先降后升”现象：当 $w$ 过大导致分片数接近接触点数 $r^*(N)$ 时，有限样本涨落项 $"有接触可能的片数" / (2 r^*(N))$ 将主导 $hat(I)_w (N)$ 并使其反弹上升。需要强调的是，有限数值计算仅构成对公设直观合理性的经验检验，而#strong[不]构成任何意义上的渐近证明。

= 条件推演、渐近公式与公设的极小化 <sec:results>

== 相对熵凸下界与定性存在性定理

记函数
$ psi(x) = x ln x - x + 1 quad (x >= 0), quad psi(0) = 1. $ <eq:psi>
$psi$ 在 $[0, infinity)$ 上严格凸，在 $x = 1$ 处取得唯一零点 $psi(1) = 0$，在 $[0, 1]$ 上由 $1$ 严格递减至 $0$，在 $[1, infinity)$ 上严格递增至 $+infinity$（@fig:psi）。其直观含义在于：若镜子两侧从未同时出现素数（$R(N) = 0$），则观测到“$n$ 为素数”必然排除了“$N - n$ 为素数”，这种排斥本身即构成至少 $1$ 单位（按 $K_w (N)$ 归一）的条件互信息。

#figure(
  image("figures/fig4-phi.svg", width: 64%),
  caption: [凸下界函数 $psi(x) = x ln x - x + 1$。在无接触点 $x = 0$ 处有 $psi(0) = 1$，故 $hat(I)_w (N) < 1$ 严格排除 $R(N) = 0$；在 $x = e$ 处同样有 $psi(e) = 1$。],
) <fig:psi>

#theorem(num: "A", title: "信息下界与存在性")[
  设 $N >= 6$ 为偶数，取 $w >= 1$ 且 $K_w (N)>0$。则有
  $ hat(I)_w (N) >= psi((R(N)) / (K_w (N))). $ <eq:thmA>
  特别地，若 $hat(I)_w (N) < 1$，则 $N$ 可表示为两个不整除 $N$ 的素数之和 $N = p + q$；且满足此条件的有序表示数至少为
  $ r^*(N) >= x(hat(I)_w (N)) dot K_w (N) phi(N), $
  其中 $x(eta)$ 为方程 $psi(x) = eta$ 在 $[0, 1]$ 内的唯一解。
]

证明（附录 A.3）仅包含三个初等步骤：（i）将 $2 times 2$ 联合分布合并为“接触/非接触”两格并应用数据处理不等式；（ii）应用二元相对熵下界 $d(a || b) >= b psi(a \/ b)$（引理 1，附录 A.2）；（iii）利用 $psi$ 的凸性与 Jensen 不等式对所有正权分片求和。值得注意的是，该证明完全未使用素数的任何算术性质：将“素数”替换为任意整数子集 $A subset.eq NN$，结论依然原封不动成立。

#corollary(num: "A′")[
  弱熵公设 $E'$ 蕴含：存在 $N_*$，使得每个偶数 $N >= N_*$ 均可表示为两个素数之和。
]

#corollary(num: "A″")[
  有效熵公设 $E_("eff")$ 蕴含完整的二元哥德巴赫猜想。
]

推论 A″ 由 $N >= 4 times 10^(18)$ 处应用推论 A′、$6 <= N <= 4 times 10^(18)$ 处引用 Oliveira e Silva–Herzog–Pardi（2014）[7] 的计算验证，并补以 $4 = 2 + 2$ 得到。

#remark(title: "双侧互信息的额外上界约束")[
  条件互信息同时惩罚正相关（接触过密）与负相关（接触过疏）。例如在 $N = 10, w = 1$ 处，$R/K = 2$ 导致 $hat(I)_1 (10) = 4 ln 2 approx 2.773 > 1$。由于 $psi(e) = 1$，弱熵公设 $E'$ 事实上还强迫了渐近上界 $limsup r(N) \/ (frak(S)(N) N \/ (ln N)^2) <= e approx 2.718$，这甚至强于目前已知最好的无条件筛法上界（约 $3.39$，Lichtman [41]）。对于仅推出哥德巴赫存在性而言，这一上界要求是冗余的，第 @sec:slim 节将予以彻底剥离。
]

== 渐近稳定性与二元 Hardy–Littlewood 公式

#theorem(num: "B", title: "二元 Hardy–Littlewood 渐近公式")[
  渐近熵公设 $E$ 蕴含二元 Hardy–Littlewood 渐近公式：当偶数 $N -> infinity$ 时，
  $ r(N) = (1 + o(1)) frak(S)(N) N / (ln N)^2. $
]

证明思路（附录 A.4–A.5）如下：由定理 A，$hat(I)_(w(N)) (N) -> 0$ 迫使 $psi(R(N) / K_(w(N)) (N)) -> 0$，由 $psi$ 的连续性与唯一零点 $x = 1$ 得 $R(N) / K_(w(N)) (N) -> 1$；另一方面，利用 Siegel–Walfisz 定理可严格证明引理 K：$K_(w(N)) (N) phi(N) = (1 + o(1)) frak(S)_(w(N)) (N) N \/ (ln N)^2$，且截断奇异级数 $frak(S)_(w(N)) (N) \/ frak(S)(N) -> 1$。由此即得 $r^*(N)$ 与 $r(N)$ 均渐近于 $frak(S)(N) N \/ (ln N)^2$。这一结果清晰显示了熵公设 $E$ 的强度冗余：它不仅推出存在性，而且推出精确的主项渐近公式。

== 卡方夹逼与算术级数均方分布猜想

为双向标定熵公设 $E$ 的精确强度，我们给出 $hat(I)_w (N)$ 的上下界夹逼。

#proposition(num: "C", title: "熵与卡方偏差的夹逼不等式")[
  设 $N >= 6$ 为偶数，$w >= 1$，且 $K_w (N) > 0$。则
  $ psi(R / K) <= 1 / K sum_(t: b_t > 0) P(t) b_t psi(a_t / b_t) <= hat(I)_w (N) <= 1 / K sum_(t: 0 < p_t, q_t < 1) P(t) ((a_t - b_t)^2) / (b_t (1 - p_t)(1 - q_t)), $
  其中边界片（$p_t in \{0, 1\}$ 或 $q_t in \{0, 1\}$）恒有 $a_t = b_t$，其对互信息的贡献为 $0$。
]

在二元镜像情形下，可进一步将 $hat(I)_w (N)$ 精确拆解为“总配对数误差”与“跨余数轨道分配误差”之和，并给出逆向充要条件。记 $s = R \/ K$；当 $R, K > 0$ 时，定义实际与预测配对在各余数分片上的归一化分布
$ nu_t = (P(t) a_t) / R, quad mu_t = (P(t) b_t) / K. $

#proposition(num: "C′", title: "总量项与分布项的精确分解及二元逆向充要条件")[
  设 $N >= 6$ 为偶数，$w >= 1$，且 $K = K_w (N) > 0, R = R(N) > 0$。则有精确分解
  $ hat(I)_w (N) = psi(s) + underbrace(s D(nu || mu), J_w (N)) + U_w (N), $ <eq:decomp-Cprime>
  其中 $U_w (N) >= 0$ 为其余三格 $(1, 0), (0, 1), (0, 0)$ 的归一化非负贡献。此外，若所有非空分片均满足 $p_t, q_t <= 1\/2$，则
  $ 0 <= U_w (N) <= 6 (|s - 1| + sqrt(2 D(nu || mu))). $
  由此，在缓慢增长模数 $w(N)$ 下（由引理 K 知各非空片边际最终不超过 $1\/2$），有二元充要等价：
  $ hat(I)_(w(N)) (N) -> 0 quad <==> quad s -> 1 space "且" space D(nu || mu) -> 0. $
]

#strong[直观对照（为何总量准确不足以保证 $hat(I) -> 0$）.] 在一般抽象 $2 times 2$ 分片概率表中，取两片等权（$P(1) = P(2) = 1\/2$），两片边际均为 $p_t = q_t = u in (0, 1\/2)$，实际接触率分别为 $a_1 = 2 u^2, a_2 = 0$。此时 $R = K = u^2$（$s = 1, psi(s) = 0$），总配对数完全精确；但预测轨道比例为 $mu = (1\/2, 1\/2)$、实际轨道比例为 $nu = (1, 0)$，故分布项 $J = ln 2$，而余项 $U = O(u) -> 0$，导致 $hat(I) -> ln 2$。该例表明归一化镜像熵严格分离了总量偏差 $psi(s)$ 与轨道分配偏差 $J$，也说明二元 $2 times 2$ 表的单自由度逆向控制不能直接搬至第 6.3 节的高维（$k >= 3$）情形。命题 C′ 的完整证明见附录 A.6，并已在 Lean 4（`GoldbachEntropy/Decomp.lean`）中以初等方法（含无微积分有限分布 Pinsker 不等式）完整验证。

命题 C 给出两个不同方向的估计。令 $mu_t = P(t)b_t \/ K$，略去 $b_t=0$ 的片。若 $hat(I)_w (N) -> 0$，则 $a_t \/ b_t$ 在 $mu$ 下依概率趋于 $1$，因为对每个固定的正偏差，$psi$ 在相应偏差区间上有严格正下界。反之，命题 C 上界中的加权平方误差趋零足以推出熵公设。为得到这一估计，考虑猜想 HL-AP（Hardy–Littlewood 猜想在小模数算术级数上的一致形式）：对任意固定 $A > 0$，对所有模数 $q <= (ln N)^A$ 及满足 $gcd(t(N - t), q) = 1$ 的余数 $t$，一致地有
$ \#\{n <= N - 1 : n equiv t space (op("mod") q), space n "与" N - n "皆为素数"\} = (1 + o(1)) N / (q (ln N)^2) product_(p divides q) (p / (p - 1))^2 product_(p divides.not q) beta_p (N), $
其中 $beta_p (N) = (1 - nu_p \/ p)(1 - 1 \/ p)^(-2)$（$p divides N$ 时 $nu_p = 1$，否则 $nu_p = 2$）。

#proposition(num: "D", title: "HL-AP 蕴含熵公设（证明梗概）")[
  若猜想 HL-AP 成立，则渐近熵公设 $E$ 成立。
]

命题 D 的论证梗概见附录 A.7（称为梗概是因为 HL-AP 中 $o(1)$ 的一致性与坏片细节未作逐行展开）。汇总上述蕴含链：
#align(center)[#block(above: 0.7em, below: 0.7em)[
  HL-AP（猜想） $==>$ 熵公设 $E$ $==>$ 二元 Hardy–Littlewood 公式 $==>$ 充分大偶数的哥德巴赫猜想.
]]
这里区分了分片计数与总量计数。以上蕴含链尚不能将熵公设 $E$ 与其中任一计数猜想等同。

== 单侧亏损散度与公设的三步极小化 <sec:slim>

既已确认 $E$ 和 $E'$ 蕴含了超出存在性所需的上界约束与余数分片，自然之问是：若逐步剥离一切非必要条件，真正不可削弱的“最小核心”究竟是什么？为此定义#strong[单侧接触亏损散度]与#strong[单侧碗形函数]：
$ d_(-)(a || b) = d(a || b) dot bb(1)[a < b], quad psi^(-)(x) = psi(x) dot bb(1)[x < 1], $
其中 $d(a || b)$ 为二元相对熵；并记归一化单侧亏损为 $hat(I)_w^(-) (N) = (sum_t P(t) d_(-)(a_t || b_t)) \/ K_w (N)$。我们执行三步削弱：
1. #strong[取消过密惩罚：] 仅在接触低于预测（$a_t < b_t$）时计入亏损，正相关（$a_t >= b_t$）归零。这自动消除前述 $e approx 2.718$ 的上界要求，且在真实素数 $N = 10, w = 1$ 处即呈严格削弱：$hat(I)_1^(-) (10) = 0 < 1 < 4 ln 2 = hat(I)_1 (10)$。
2. #strong[取消余数分片（退回 $w = 1$）：] 对一切整数 $N >= 3$，取 $N - 1$ 的任一素因子 $p$，则 $p$ 与 $N - p$ 均落入 $Omega_N$，故无条件有 $K_1 (N) > 0$，无需借助 Siegel–Walfisz 定理或显式假设 $K_w (N) > 0$。且若 $0.66 <= a \/ b <= 1$（低于 $C_2 approx 0.66016$）且 $0 < b <= 0.1$，单侧亏损上界 $d_(-)(a || b) \/ b <= (1 - a \/ b)^2 \/ (1 - b) < 1 \/ 7$（精确值 $psi(C_2) approx 0.0657$），即不按余数分片在启发式下仅消耗不到 $7%$ 的预算。
3. #strong[压至凸下界本身：] 以 $psi^(-)(R(N) \/ K_1 (N)) < 1$ 替代 $hat(I)_1^(-) (N) < 1$。

#proposition(num: "E", title: "公设的三步极小化")[
  对任意整数 $N >= 3$，在不分片（$w = 1$）的约化样本空间 $Omega_N$ 上恒有 $K_1 (N) > 0$，并且成立如下蕴含与等价链：
  $ hat(I)_1 (N) < 1 quad ==> quad hat(I)_1^(-) (N) < 1 quad ==> quad psi^(-)((R(N)) / (K_1 (N))) < 1 quad <==> quad r^*(N) > 0. $
]

证明见附录 A.10，并已在 Lean 4（`GoldbachEntropy/Slim.lean`）中完整通过机械验证（含 $N = 10$ 的严格削弱见证 `witness_N10` 与 $1 \/ 7$ 预算余量界 `unconditioned_headroom`）。需说明一处细微逻辑关系：对于一般集合，$hat(I)_(w(N)) (N) < 1$ 并不逻辑蕴含 $hat(I)_1 (N) < 1$（二者的条件变量与分母归一化不同），故第二步是替换为一条更简明的公设而非 $E'$ 的推论；然而弱熵公设 $E'$ 依然直接推出最小核心，因为对任意满足 $K_w > 0$ 的分辨率 $w$ 均有 $hat(I)_w >= hat(I)_w^(-) >= psi^(-)(R \/ K_w)$，而 $psi^(-)(R \/ K_w) < 1 <==> r^*(N) > 0$。

命题 E 的等价对象是约化计数的正性。若 $p+q=N$ 且 $p,q$ 为素数，则 $gcd(p,N)=gcd(p,q)$，所以约化样本恰好排除了 $p=q$。对每个偶数 $N>=4$，普通表示数满足
$ r(N)>0 quad <==> quad psi^(-)(R(N) \/ K_1(N)) < 1 quad "或" quad N\/2 "为素数". $
例如 $6=3+3$ 而 $r^*(6)=0$。此判据改写了存在性问题，尚需独立的算术估计来验证它。

= 以熵公设为原点的放宽坐标系与反例边界 <sec:compass>

== 四个放宽维度与既有文献谱系

将镜像熵公设置于坐标系原点，它同时施加三项刚性要求：对每个偶数 $N$ 逐点成立、两侧均要求为真素数（$lambda = -1$）、以及反射耦合 $n mapsto N - n$ 无额外偏移。如 @fig:compass 与 @tab:compass 所示，解析数论中众多已知定理与猜想均可统一解释为从原点出发、沿四个维度之一放松了某项要求。

#figure(
  image("figures/fig6-slim-compass.svg", width: 96%),
  caption: [公设三步极小化与四维放宽坐标系。(a) 命题 E 的削弱流程与 $w = 1$ 预算余量；(b) 以熵公设为原点的四个放宽方向及其对应的阻塞反例。],
) <fig:compass>

#figure(
  caption: [以熵公设为原点的四维放宽谱系与反例检验汇总。],
  booktabs-table(
    columns: (1.0fr, 1.25fr, 1.95fr, 1.25fr),
    header: ([放宽维度], [放松了原点的哪项要求], [代表性结果或猜想], [反例检验（附录 B）]),
    [方向一：平均化或增维], [放弃逐点 $N$，换取共享预算], [几乎所有偶数 [6, 29–32]（熵版本见命题 F [78, 79]）；三素数定理 [3, 4]；Tao (2016) [12]；Green–Tao (2008) [14]], [稀疏删除集合（B.1）挡住此类松弛],
    [方向二：放宽目标对象], [允许合数或改用粗化性质], [奇异级数与上界筛法；陈景润“$1 + 2$”及其加强 [5, 39, 40, 44]；Liouville 颜色 $lambda$], [Selberg 伪权重与错位构型（B.3–B.4）挡住前两类],
    [方向三：仅控单侧边际], [不约束联合 $a_t$，仅控制单侧 $p_t, q_t$], [Siegel–Walfisz → Bombieri–Vinogradov ($theta = 1\/2$) [8] → GRH（显式常数）→ Elliott–Halberstam ($theta = 1$)], [Selberg 伪权重（B.3–B.4）同样挡住此方向],
    [方向四：更换底层空间], [离开整数一维切片，转入多项式环或高维形式], [奇特征函数域 $FF_q [t]$（$q$ 足够大）[17, 18]；$x^2 + y^4, x^3 + 2 y^3$ [10, 11]（双线性估计突破奇偶障碍）], [低次反例 $t^2 + t in FF_2 [t]$（B.2）刻画低处失败],
  ),
) <tab:compass>

沿方向一（允许零密度例外集），渐近熵公设 $E$ 的无条件量化版本实际上已经成立——借助 Salmensuu（2022）[78, 定理 1.4] 在算术级数哥德巴赫问题上的平均误差界与 Siegel–Walfisz 定理 [79, 推论 11.19]，不仅能推出“几乎所有偶数有表示”，还能同时控制总量项 $psi(s)$ 与跨轨道分布项 $J_w (N)$：

#proposition(num: "F", title: "几乎所有偶数上的无条件剩余熵渐近")[
  沿用 $w = w(N) = max(1, floor(log_2 floor(log_2 N)))$、$W = product_(p <= w) p$，记 $L = ln X$、$epsilon = (ln L) \/ L$，并设
  $ rho_w (N) = product_(p > w, p divides.not N) (1 - 1 / (p - 1)^2). $
  则对任意固定 $A > 0$，在区间 $[X, 2X]$ 内除至多 $O_A (X \/ L^A)$ 个例外偶数外，其余偶数一致地满足
  $ hat(I)_(w(N)) (N) = psi(rho_(w(N)) (N)) + O(epsilon / w(N)) = O(1 / w(N)^2), quad J_(w(N)) (N) = O(epsilon^2). $
]

命题 F 的完整五步证明见附录 A.12。值得留意的是，误差项 $epsilon \/ w(N) = O(1 \/ L) = o(1 \/ w(N)^2)$ 远小于首项 $psi(rho_w (N)) approx (1 - rho_w (N))^2 \/ 2$；故对几乎所有偶数，真实剩余熵由截断奇异级数的尾部偏差 $psi(rho_w)$ 主导，而分布项 $J_w$ 更被压至 $O(epsilon^2)$。当然，该例外集虽密度为零仍可能包含无穷多个偶数，因此并未证得逐点公设 $E$（见附录 H.4）。

== 三类阻塞反例的边界检验

任何旨在刻画二元哥德巴赫的候选公设，至少须能排除已知的失败构型。本文梳理了三类反例，分别用于检验上述坐标轴（严格构造与证明见附录 B）：
1. #strong[稀疏删除集合（检验方向一）：] 按超指数稀疏偶数序列 $N_1 = 10, N_(k+1) = 2^(N_k)$，从素数集中删去所有满足 $N_k \/ 2 <= q < N_k$ 且 $N_k - q$ 亦为素数的 $q$。余集 $A$ 满足 $pi_A (x) = pi(x)(1 + O(ln ln x \/ ln x))$ 且在每个固定模数的各余数类中主项与素数一致，却在每个 $N_k$ 上不存在两数之和表示（附录 A.8）。由定理 A，A 版本的剩余信息在所有 $N_k$ 上均满足 $hat(I)_w^A (N_k) >= 1$。故一切仅依赖均值或一阶密度的统计公设均无法排除此类集合。
2. #strong[$FF_2 [t]$ 中的 $t^2 + t$（检验方向四）：] 在二元域多项式环 $FF_2 [t]$ 中，若限定加数次数不超过 $deg(N)$（对应 $1 <= n <= N - 1$），次数不超过 $2$ 的不可约多项式仅有 $t, t+1, t^2+t+1$，两两之和无法凑出 $t^2 + t$，故定理 A 给出该点剩余信息量至少为 $1$。已有函数域哥德巴赫正面结果（Bender 2014 [17]：固定次数、奇特征 $q -> infinity$；Sawin–Shusterman 2022 [18, Remark 1.2]：所有次数、奇特征且 $q > 685090 p^2$）均#emph[不]涵盖特征为 $2$ 的 $FF_2 [t]$，“$FF_2 [t]$ 在高次数下成立”尚无文献证明。
3. #strong[Selberg 奇偶伪权重与反相关错位构型（检验方向二、三）：] 如第 @sec:geometry 节所述，若将 $xi, eta$ 弱化为仅依赖同余片的事件，则该弱化公设无法区分真素数与 Selberg 偶奇偶性伪权重（@fig:zipper(c) 右图）。熵公设因直接作用于素数示性变量而通过检验，但也正因此将奇偶障碍直接纳入假设。

== 平均自由度与奇偶容忍度的二维投影

在四个维度中，与二元哥德巴赫最直接相关的是方向一与方向二，可投影为二维平面（@fig:twoaxes；详细文献参数见附录 C.7）：
- #strong[横轴（平均自由度）：] 方程 $p + q = N$ 在固定 $N$ 后仅剩一个自由变量用于计数表示个数，无冗余自由度可供平均。向右依次为 Linnik 型结果（$N = p + q + 2^(k_1) + dots + 2^(k_K)$ [36–38, 42, 43]）、几乎所有偶数 [6, 29–32] 及三素数定理 [3, 4]。三素数问题之所以无条件可证，核心在于附加变量 $r$ 提供了共享预算：圆法中 Parseval 恒等式将总能量 $integral_0^1 |S(alpha)|^2 dif alpha$ 固定为约 $N ln N$，小弧上的任一非平凡上界即可乘以该预算压制误差；而二元情形仅含 $S(alpha)^2$，丧失了可供乘以小因子的额外因子（附录 C.3）。
- #strong[纵轴（奇偶容忍度）：] 纯筛法采用“$1 + a$”型表述：$N = p + r q$，其中 $p, q$ 为素数，$r = 1$ 或为不超过 $q^(a - 1)$ 的素数。陈景润定理对应 $a = 2$，近期预印本已推进至 $a approx 1.70$ [40, 44]（在加权 Elliott–Halberstam 猜想下可达 $a = 1.4$ [39]）。然只要 $a > 1$，右侧仍允许 $lambda = +1$ 的半素数，奇偶障碍尚未触及。

#figure(
  image("figures/fig7-two-axes.svg", width: 82%),
  caption: [二维放宽投影：横轴为可供平均的自由度（方向一），纵轴为对 $lambda = +1$ 半素数的容忍度（方向二）。二元哥德巴赫位于两轴均不松弛的原点。],
) <fig:twoaxes>

== 障碍定位：非平均双点奇偶估计的缺失

综合上述坐标系分析，即便在广义黎曼猜想（GRH）成立的前提下，GRH 仅将各单模数 $d$ 的误差压至 $O(N^(1/2) (ln N)^2)$ 并消除 Siegel 零点从而给出显式常数，其对模数 $d <= D$ 求和后的平均分布水平仍停留于 $theta = 1\/2$（与无条件的 Bombieri–Vinogradov 定理持平），且依然只控制单侧边际 $p_t, q_t$ 而不约束联合接触 $a_t$（附录 C.2）。目前已知能够真正识别 $lambda(n) = plus.minus 1$ 的工具主要有两类：一是应用于特殊二元多项式（如 $x^2 + y^4, x^3 + 2y^3$）的双线性估计（方向四），二是依赖对数平均与熵递减预算的 Tao 熵方法（方向一，附录 C.1）。二元哥德巴赫所真正缺失的，是一种#strong[无需平均即可区分 Liouville 奇偶性的双点估计]——这正是熵公设所直接假设的分析对象。

= 一般加乘耦合公设族与算术逻辑层级 <sec:general>

== 加法与乘法一阶子理论的可判定性对比

回到引言第 1.2 节所述的一阶可判定性二分：$(NN, +)$ 与 $(NN, times)$ 各自拥有各自的天然对称——加法侧为平移（及反射 $n mapsto N - n$），乘法侧为伸缩——且“素数”仅在后者中可定义。几乎所有关于素数加法构型的经典猜想（哥德巴赫、孪生素数、Hardy–Littlewood $k$ 元组、多项式素数取值）本质上均在询问同一个问题：#emph[加法侧的对称操作是否在乘法侧留下超越同余修正的统计痕迹]。

== 一般构型族、耦合公设与广义存在性定理

将上述思想推广至任意加法或多项式映射元组：设 $cal(L) = (L_1 (n), dots, L_k (n))$ 为一组作用于 $n$ 上的映射（构型）。固定非空有限样本集 $S subset.eq NN$（赋予均匀分布）及分辨率 $W >= 1$，令 $xi_i = bb(1)[L_i (n) "为素数"]$，$tau = n op("mod") W$。设参考模型 $Q(dot | t)$ 在每一分片 $tau = t$ 上为 $\{0, 1\}^k$ 上的正边缘独立乘积分布，其各分量边际取 Granville 意义下的余数修正预测概率。定义
$ K_(cal(L)) = sum_t P(t) Q(xi_1 = dots = xi_k = 1 | t), quad R_(cal(L)) = sum_t P(t) P(xi_1 = dots = xi_k = 1 | t), $
以及按 $K_(cal(L))$ 归一化的条件相对熵
$ hat(I)_(cal(L)) = (D(P_(xi | tau) || Q | tau)) / (K_(cal(L))). $

#postulate(num: "2", title: "一般加乘耦合公设族 P_L")[
  对每个容许构型 $cal(L) = (L_1, dots, L_k)$，在适当的渐近极限下（镜像构型取 $N -> infinity$，平移与多项式构型取样本区间 $S = \{1, dots, X\}$ 且 $X -> infinity$，同时分辨率 $w$ 随之缓慢增长至无穷），均有 $hat(I)_(cal(L)) -> 0$。
]

#strong[熵公设作为镜像实例.] 对双分量（$k = 2$）情形，在每一分片 $tau = t$ 上相对熵满足经典的链式分解（Cover–Thomas [26, 第 2 章]），按分片权重 $P(t)$ 加权求和即得
$ D(P_(xi eta | tau) || Q_(xi | tau) times.o Q_(eta | tau) | tau) = I(xi; eta | tau) + D(P_(xi | tau) || Q_(xi | tau) | tau) + D(P_(eta | tau) || Q_(eta | tau) | tau). $ <eq:chain>
单片恒等式 `kl_chain_decomp_2x2` 已在 Lean 4（`GoldbachEntropy/General.lean`）中完成形式化验证。当参考模型 $Q$ 的分片边缘取实际经验边缘时，后两项归零，@eq:chain 精确退化为第 @sec:entropy 节的条件互信息 $I(xi; eta | tau)$。对于镜像构型 $(n, N - n)$，单侧经验边缘由 Siegel–Walfisz 定理控制，启发式估计表明模型边缘与实际边缘之差所贡献的散度远小于 $K$（但本文未给出逐行误差证明）。

定理 A 的推导完全可以推广至任意 $k$ 分量构型：

#theorem(num: "A*", title: "一般构型下的相对熵下界与存在性")[
  对任意 $k$ 分量构型 $cal(L) = (L_1, dots, L_k)$、任意非空有限样本集 $S$、任意分辨率 $W >= 1$ 以及任意正边缘独立参考模型 $Q$，若 $K_(cal(L)) > 0$，则有
  $ hat(I)_(cal(L)) >= psi((R_(cal(L))) / (K_(cal(L)))). $
  特别地，若 $hat(I)_(cal(L)) < 1$，则必存在 $n in S$ 使得 $L_1 (n), dots, L_k (n)$ 全部同时为素数。此外，沿任意序列若 $K_(cal(L)) > 0$ 且 $hat(I)_(cal(L)) -> 0$，则 $R_(cal(L)) \/ K_(cal(L)) -> 1$。
]

完整证明见附录 A.11，且全部核心陈述（`dBin_le_klDiv`、`ihat_gen_ge_psi`、`ratio_tendsto_one_gen`、`theoremA_star_psi`、`theoremA_star`）均已在 Lean 4（`GoldbachEntropy/General.lean`）中通过验证。对 @tab:family 的每一行须分别假设相应的熵公设，并另行估计预测计数 $|S| K_(cal(L))$。例如对 $(n,n+2)$，实测配对数 $X R_(cal(L))$ 与预测配对数 $X K_(cal(L))$ 渐近等价，故后者趋于无穷即可推出孪生素数无穷多。要得到特定的渐近公式，还须证明预测计数具有该主项。若用经验边际构造 $Q$，须单独处理边际为 $0$ 或 $1$ 的片，不能直接套用全支撑结论。镜像二元情形见命题 C 与附录 A.7。

#figure(
  caption: [一般加乘耦合公设族 $P_(cal(L))$ 的典型实例。各行均需相应的预测计数渐近式。],
  booktabs-table(
    columns: (1.2fr, 1.0fr, 2.1fr, 0.85fr),
    header: ([构型 $cal(L)$], [对应分支], [$hat(I)_(cal(L)) -> 0$ 蕴含的结论], [现状]),
    [$(n, N - n)$], [熵公设 $E$], [充分大偶数的表示及二元 Hardy–Littlewood 公式], [猜想],
    [$(n, n + 2)$], [孪生素数], [孪生素数无穷多且满足 Hardy–Littlewood 渐近], [猜想],
    [$(n + h_1, dots, n + h_k)$], [$k$ 元组], [每个容许 $k$ 元组无穷多并符合奇异级数密度], [猜想],
    [$(f_1 (n), dots, f_k (n))$], [Bateman–Horn], [多项式同时取素数公式 [52] 及 Ulam 螺旋斜线], [猜想],
  ),
) <tab:family>

== 历史脉络与归一化相对熵的逆向条件

“加法与乘法近似独立”并非本文首创，而是一条拥有长期研究历史且已在各种弱化意义下得到部分证实的思想主线：
- #strong[概率数论中的统计独立性：] Kac（1959）[53] 系统阐述了不同素数整除事件的近似独立性；Erdős–Kac 定理（1940）[54] 在均值意义下严格证明了不同素因子个数 $omega(n)$ 的正态分布律。
- #strong[Möbius 随机性与 Chowla 猜想：] Sarnak（2011）[57] 与 Chowla（1965）[58] 分别提出了 Möbius/Liouville 函数与低复杂度序列及自身平移的正交性猜想。目前已证实的版本均放松了复杂度或平均方式，包括周期序列（等价于算术级数素数定理）、幂零序列（Green–Tao 2012 [59]）、对数平均两点 Chowla（Tao 2016 [12]）及对数平均奇数阶 Chowla（Tao–Teräväinen 2018 [60]）。
- #strong[和积现象：] Erdős–Szemerédi（1983）[55] 猜想任意有限整数集 $A$ 满足 $max(|A + A|, |A dot A|) >= |A|^(2 - o(1))$；目前无条件证明仍仅达 $4/3$ 略上方（如 Solymosi 2009 [56]）。
- #strong[信息论在素数分布中的应用：] Kontoyiannis（2007）[34] 等用熵重构了 Chebyshev 型经典估计，但未将加乘剩余信息提炼为条件公设。

#strong[正向结论与逆向条件.] 记 $P_t,Q_t$ 为第 $t$ 片的实际分布与全支撑参考分布，$K = K_(cal(L)) > 0$，$R = R_(cal(L))$。定理 A\* 将全体分量同时为 $1$ 的事件从联合分布中单独取出，给出 $hat(I)_(cal(L)) -> 0 ==> R \/ K -> 1$。由 Pinsker 不等式 [50] 亦可得联合分布与参考模型（取相同分片权重）的总变差趋于零。仅凭总变差趋零，尚不能控制稀有事件的相对误差。

反向需要控制整个联合分布在 $K$ 尺度下的误差。由 $ln z <= z - 1$ 得 $D(P_t || Q_t) <= chi^2(P_t || Q_t)$。因此一个充分条件是
$ C := sum_t P(t) sum_(x in \{0,1\}^k) (P_t(x) - Q_t(x))^2 / Q_t(x) = o(K). $
若 $rho = max_(t,x) |P_t(x) \/ Q_t(x) - 1| -> 0$（只计正权片），由下面的展开还可得 $hat(I)_(cal(L)) = (1\/2 + O(rho)) C \/ K$。在此前提下，上述加权平方误差条件也是必要的。镜像二元情形有额外结构：参考边际取实际边际时，四格偏差由 $a_t - b_t$ 唯一确定，命题 D 结合命题 C 的上界及坏片估计作逆推（附录 A.7）。一般构型不能仅凭全支撑与 $rho -> 0$ 得出同样结论。

#strong[三变量反例.] 只取一片，设 $Q$ 为三个独立伯努利变量的联合分布，参数均为 $u$，$u -> 0^+$。设 $h = u^(5/2)$，令 $P=Q+Delta$，其中
$ Delta_("110") = Delta_("000") = h, quad Delta_("100") = Delta_("010") = -h, $
其余四格保持不变。改动限于第三位为 $0$ 的子表，各行、各列增量和为零。故三个一维边际均保持不变，且 $R=P("111")=Q("111")=u^3=K$。当 $0<u<1\/2$ 时，改动四格中最小的参考概率为 $Q("110")=u^2(1-u)$，故 $rho = sqrt(u) \/ (1-u) -> 0$，$u$ 充分小时 $P$ 也有全支撑。

记 $v_x=Delta_x \/ Q(x)$。对 $|v_x| <= rho < 1\/2$，有 $(1+v_x) ln(1+v_x) = v_x + v_x^2\/2 + O(|v_x|^3)$。乘以 $Q(x)$ 后求和，一阶项因 $sum_x Delta_x = 0$ 消去，三阶余项总量为 $O(rho C)$。用自然对数并代入四格概率得
$ C = h^2 (1/(u^2 (1-u)) + 2/(u (1-u)^2) + 1/(1-u)^3) = u^3/(1-u)^3, $
$ (D(P || Q))/K = (1/2 + O(rho)) C/K -> 1/2. $
计数完全准确时，前两位仍有 $P("110")+P("111")=u^2+h$，其相关性不体现在 $R$ 中。对于这个反例，定理 A\* 只给出 $hat(I)_(cal(L)) >= psi(1)=0$，与上述极限相容。把 $h$ 换成 $c u^(5/2)$（固定 $c>0$），极限即为 $c^2\/2$。这是对一般概率分布逆推的反例，未涉及真实素数是否满足相应公设。取整数 $m>=2$、$u=1\/m^2$、$c=1$ 时，两分布可由 $m^6$ 个等权样本精确实现，见 `paper/check_kl_converse.py`。

== 多项式构型与 Ulam 螺旋的局部因子检验

Stein、Ulam 与 Wells（1964）[51] 将正整数排列为方形螺旋后观察到显著的素数聚集斜线。事实上，这些斜线对应特定二次多项式，其聚集强度完全由两类已知规律解释：一是奇偶性（同一对角线奇偶性恒定），二是 Hardy–Littlewood 猜想 F [1] 中由各素数 $p$ 上多项式同余根数 $omega_f (p)$ 决定的局部因子之积
$ C_f = product_p (1 - (omega_f (p)) / p) / (1 - 1 / p). $
@tab:ulam 列出了纯 Python 标准库脚本 `paper/ulam_check.py` 对三个典型二次多项式在 $1 <= n <= 10^6$ 范围内的计算结果（其中 $C_f$ 截断计算至素数 $p <= 2 times 10^6$）。

#block(breakable: false)[
#figure(
  caption: [三个二次多项式在 $1 <= n <= 10^6$ 上素数计数的 Hardy–Littlewood 猜想 F 检验（局部因子乘积截断至 $p <= 2 times 10^6$）。],
  booktabs-table(
    columns: (1.25fr, 1.0fr, 1.05fr, 1.1fr, 0.95fr, 1.15fr),
    align: (left, right, right, right, right, right),
    header: ([多项式 $f(n)$], [局部因子 $C_f$], [实际素数数], [猜想 F 预测], [实际 ÷ 预测], [朴素预测 $sum 1\/ln f(n)$]),
    [$n^2 + n + 41$], [$6.6405$], [$261\,080$], [$261\,057$], [$1.0001$], [$39\,313$],
    [$n^2 + n + 1$], [$2.2414$], [$88\,118$], [$88\,117$], [$1.0000$], [$39\,314$],
    [$n^2 + 1$], [$1.3727$], [$54\,110$], [$53\,969$], [$1.0026$], [$39\,315$],
  ),
) <tab:ulam>
]

著名的欧拉多项式 $n^2 + n + 41$ 的素数密度高于朴素预测达 $6.64$ 倍，但扣除局部因子 $C_f$ 后与猜想 F 预测的比值仅为 $1.0001$。这一现象印证了耦合公设在多项式构型上的直观含义：一旦剔除尺度密度与局部同余两类规律，目前在有限范围内尚未观察到额外剩余结构（尽管连 $n^2 + 1$ 是否有无穷多个素数仍属开放猜想）。

== 算术量词层级、$Pi_1$ 独立性陷阱与非标准模型下的平行公设类比

按算术层级（arithmetical hierarchy）分类，本文涉及的陈述处于不同复杂度：
- #strong[二元哥德巴赫猜想是 $Pi_1$ 陈述：] 形式为 $forall N >= 4, (2 divides N -> exists p <= N, p "与" N - p "皆为素数")$，仅含一个无界全称量词。
- #strong[有效熵公设 $E_("eff")$：] 在能证明 Lindemann 定理的算术系统（如 ZFC 或相应的 PA 扩充）中，每个 $hat(I)_(w(N)) (N) < 1$ 均可有限判定（附录 A.9），故 $E_("eff")$ 等价于 $Pi_1$ 陈述（在语法上有理逼近形式为 $Pi_2$，极弱系统 $Q$ 不足以完成该归约）。
- #strong[弱熵公设 $E'$ 为 $Sigma_2$ 陈述]（$exists N_* forall N >= N_*, hat(I)_(w(N)) (N) < 1$），#strong[渐近熵公设 $E$ 为 $Pi_3$ 陈述]（$forall epsilon in QQ_(>0), exists N_0, forall N >= N_0, hat(I)_(w(N)) (N) < epsilon$），而#strong[一般耦合公设族 $\{P_(cal(L))\}$] 构成无穷多个 $Pi_3$ 陈述的公设模式。

由此必须澄清一个常见的逻辑陷阱：#strong[不能声称“哥德巴赫猜想不可证，因而只是公设”。] 原因在于哥德巴赫猜想是 $Pi_1$ 陈述；若它在标准自然数模型 $NN$ 上为假，则必存在具体的有限反例 $N_0$，可在 PA 乃至更弱的 Robinson 算术 $Q$ 中通过有限计算加以否证。故由逆否命题，#emph[只要哥德巴赫猜想独立于 PA，它在标准整数上就必然为真]。换言之，证明其独立于 PA 本身即（在更强元理论中）证明了该猜想。相比之下，熵公设 $E$ 作为 $Pi_3$ 陈述不受此 $Pi_1$ 陷阱约束——即便它独立于 PA，在标准整数上仍可能为假。

在此意义下，#strong[欧几里得平行公设的类比]须严格分层理解：在标准整数 $NN$（二阶皮亚诺公理的唯一模型）上不存在“自由选择”，每个 $Pi_1$ 陈述非真即假；然而在#emph[一阶 PA 的非标准模型]层面，若哥德巴赫猜想果真独立于 PA，则满足与不满足它的整数模型同时存在（后者的反例必落于非标准“无穷大”偶数上，且按 Tennenbaum 定理其加法与乘法皆不可计算），此时将哥德巴赫猜想作为额外公理加入算术系统，确与平行公设在多种合法几何世界中挑选欧氏平面相类似。关于沿这一方向将加乘独立（或哥德巴赫猜想）严格证为相对独立公设的三步模型论路线及三条现实切口，详见 @app:roadmap。

= 结语与讨论 <sec:discussion>

本文从一条直观的加乘耦合先验公设出发，通过简短且完全初等的信息论推演，建立了二元哥德巴赫猜想、Hardy–Littlewood 渐近公式与局部–整体剩余信息量之间的精确联系。本文的主要学术价值可概括为四点：
1. 以可计算的归一化条件互信息 $hat(I)_w (N)$ 精确刻画了“扣除局部同余后镜像两侧近似独立”的直观；
2. 定量标定了假设强度——$< 1$ 足以推出存在性，$-> 0$ 推出 Hardy–Littlewood 公式，HL-AP 反向推出公设，单侧判据等价于 $r^*(N)>0$，普通表示还须计入对角项；
3. 构造了以熵公设为原点的四维放宽坐标系及三类反例，阐明了纯筛法、Bombieri–Vinogradov、GRH、三素数圆法与函数域结果的共同位置与障碍边界；
4. 将熵公设推广为涵盖孪生素数、$k$ 元组与 Bateman–Horn 的一般 $Pi_3$ 耦合公设树，明确哥德巴赫的派生位置并厘清 $Pi_1$ 独立性陷阱。

#strong[局限说明.] 熵公设 $E$ 与一般耦合公设族 $P_(cal(L))$ 均未得到证明，有限数值计算（$N <= 30\,030\,000$ 及 $n <= 10^6$ 的二次多项式表）不构成渐近证据；命题 D 的证明仅给出梗概，未对一致性误差与坏片细节作逐行展开；第 @sec:general 节对一般构型 $cal(L)$ 的渐近公式推论均以各自的预测计数估计为前提；文献综述受限于 2026 年 12 月的检索范围，文中引用的数篇 2026 年预印本均未经同行评审并已逐一标明。最后，数学推导、代码与 Lean 形式化主要借助大语言模型完成，虽核心定理经机器验证无误，但非形式化叙述与文献评述仍可能存在疏漏，敬请读者指正。

#strong[代码与形式化仓库.] 本文源码、Lean 4 形式化证明（`lean/`）、数值计算与绘图脚本（`paper/`）及原始讨论记录（`discussions/`）均公开于 GitHub 仓库：#link("https://github.com/allenwoods/goldbach-conjecture")[https://github.com/allenwoods/goldbach-conjecture]。

#strong[致谢.] 感谢协同工具 #link("https://github.com/Hyprial/mobe/")[mobe] 及参与本次研究讨论与审校的大语言模型与客户端（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini 及豆包［Doubao］手机 App）。作者贡献与模型分工的详细说明见附录 F。

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[后记：新的思考维度、“数形结合”的人机协同与低维投影注记]

#remark(title: "性质声明")[
  本后记讨论本文的方法论初衷与启发性的哲学推测，独立于正文所有形式定理与 Lean 证明，不作为任何数学结论的逻辑前提。
]

#heading(level: 2, numbering: none)[一、研究初衷：新的思考维度与“数形结合”的人机协同]

回顾全文，本文的核心目标并非宣称无条件证明二元哥德巴赫猜想，也不只是用信息论记号重新包装一条已知的渐近公式，而在于#strong[提供一种新的思考维度]——这恰恰是目前擅长在既有范式内推演的大语言模型所不擅长的。当代 AI 能够迅速检索文献、模仿标准技巧并完成局部推理，但很难自发跳出“整数与素数”的默认语境，重新锚定一个跨层次的问题坐标。然而，一旦人类提出这一新的坐标轴——将“加乘局部–整体剩余熵公设”置于原点——过去百年间高度专业化、彼此割裂的解析数论工作（圆法与三素数定理、陈景润 `1+2` 加权筛法、Bombieri–Vinogradov 定理、广义黎曼猜想 GRH 以及函数域上的突破），便得以在一个#strong[可被可视化解释的坐标系]（第 @sec:compass 节的四维放宽图谱与二维投影）下重新排列。由此，不同流派各自放宽了哪项要求、为何纯筛法乃至 `GRH + 纯筛法` 都停在同一堵奇偶墙前、以及哪些区域仍存在值得追问的空隙，都变得一目了然。

这一构想也回应了数学研究中一个古老的认知瓶颈。华罗庚先生在 1964 年的名言中精辟地概括了两种思维的互补：“#strong[数缺形时少直觉，形少数时难入微。]”[66] 在传统研究模式中，一名学者往往需要同时具备这两种思维：既要有严谨的符号推演与定量控制（“数”），又要有穿透公式表象的空间图像与结构直觉（“形”）。对于初学者或跨领域探索者而言，高度抽象的定义在最初往往只是晦涩的符号游戏，必须依赖前辈研究者亲手揭示背后的“形”，才能真正豁然开朗。正如爱德华·弗伦克尔（Edward Frenkel）在自传《爱与数学》[67] 中回忆的那样：十六岁时他曾对中学数学枯燥的演算毫无兴趣，一心只想研究量子物理中的夸克；直到家乡科洛姆纳的数学教授叶夫根尼·彼得罗夫（Evgeny Evgenievich Petrov）抛开公理表，先从正方形桌面的旋转与反射对称性讲起，再将这种直观图形直接映射到盖尔曼的强子“八重道”图示与对称群 $upright("SU")(3)$（乃至由十维表示预言 $Omega^-$ 粒子）之上，抽象的“群”概念才在他脑海中瞬间活了起来，成为通往现代数学的入口。

今天，人工智能正在从#strong[两个方向同时]改写这一门槛，使“数形结合”第一次成为可双向放大的协同过程：
- #strong[沿着“形少数时难入微”的方向（以“数”入微）：] 借助 Lean 4 形式化定理证明器（`Basic.lean`、`Slim.lean`、`General.lean`）与可复现数值脚本（`compute_info.py`、`ulam_check.py`），AI 能够严密核查每一个不等式、量词层级与边界反例（例如区分有限截断下的 $E$ 与最小核心 $E_("min")$ 的 $N = 10$ 见证，以及规避 $Pi_1$ 独立性陷阱），把模糊直觉锤炼为滴水不漏的严格命题；
- #strong[沿着“数缺形时少直觉”的方向（以“形”赋直觉）：] 借助空间隐喻、多层级示意图（螺线管覆盖塔、余数通道拉链式错位、三步极小化漏斗、四维放宽坐标系）与跨文献结构映射，AI 又能将原本深埋于数百页专著中的技术机制转化为可直观审视的几何图景。

在这个意义上，人类负责提出跨维度的视角与问题（“如果把剩余加乘独立作为显式公设，并围绕它重排既有定理会看到什么？”），而 AI 在“数”与“形”两个方向上同时搭桥，使研究者能够跨入过去陌生的专业领域，并将可能有价值的直觉观点以符合学术规范的形式呈现与检验。

#heading(level: 2, numbering: none)[二、哲学注记：离散“可数性”作为低维投影的几何推测]

在正文第 1.2 节中，我们指出“数”可被理解为加法与乘法两种观测叠加在同一对象上的产物。若进一步追问：素朴意义下“世界可被离散切割并逐一计数”的可数性（区别于集合论中基数 $aleph_0$ 的技术定义），是否亦只是某种观察视角下的低维投影？以下五个已证定理或正在进行的研究纲领可作为审慎思考的锚点：

1. #strong[可数性的模型相对性（定理）：] 由向下 Löwenheim–Skolem 定理，若 ZFC 一致，则存在其可数模型；在此模型内部，实数集可被证为“不可数”，而从外部元理论观之仅含可数多元素（Skolem 悖论，Skolem 1922 [61]）。故“可数”并非对象绝对内在属性，而依赖于观察者所在的形式体系。
2. #strong[整数作为连续结构的拓扑不变量（定理）：] 圆周基本群满足 $pi_1 (S^1) tilde.equiv ZZ$，整数作为闭合路径的绕数出现；在阿代尔空间中，$QQ$ 嵌入为离散格点。在这些结构中，离散整数并非先验给定的原子，而是连续几何对象的拓扑不变量。
3. #strong[平移与伸缩生成的非交换弯曲几何（定理）：] 平移 $x mapsto x + b$ 与伸缩 $x mapsto a x$（$a > 0$）组成非交换仿射群，同构于双曲平面上的简单传递作用。在紧双曲曲面上，原始闭测地线扮演“素数”角色，其计数服从与素数定理同构的素测地线定理（Selberg 1956 [63]；Huber 1959 [62]），而测地线长度本身是连续实数。
4. #strong[函数域中额外的 Frobenius 方向（定理与研究纲领）：] 有限域上代数曲线除加法与乘法外还自带 Frobenius 自同态，Weil（1948）[64] 借此证明了函数域黎曼猜想；奇特征且 $q$ 充分大的函数域哥德巴赫类比亦由此获证 [18]。寻找整数底层类似隐藏结构的“一元域” $FF_1$ 纲领（Borger [22]；Connes–Consani [21]）仍处于探索阶段。
5. #strong[阿代尔类空间上的乘法流（研究纲领）：] Connes（1999）[65] 在阿代尔类空间上研究伸缩群作用，使黎曼 $zeta$ 函数的非平凡零点作为谱线浮现，提供了“乘法即几何运动”的现成框架（尚未证明黎曼猜想）。

从这一视角看，当高维或具非交换对称性的结构（平移与伸缩原本属于同一几何对象）被投影到#strong[以 $+1$ 等距步进切割的一维离散计数切片]上时，加法平移保持可逆，乘法伸缩却发生对称破缺（素数正是这种破缺的产物）。于是二者在统计上显得彼此割裂，除局部同余痕迹外不再残留可预测的耦合信息——这正是本文“局部–整体剩余熵公设”的几何来源。沿着这条链条，#strong[二元哥德巴赫猜想（镜像反射 $n <-> N - n$）、孪生素数猜想（平移 $n <-> n + 2$）与多项式素数富集线（如 Ulam 螺旋斜线）]并非彼此孤立的巧合，而可被理解为同一离散计数投影性质在不同对称构型下的延伸表现（这也与第 @sec:general 节定理 A\* 将它们统一为同一公设树各分支形成呼应）。

同时须严格划清一处术语边界：这里所说的“一维离散计数结构”，隐含了紧耦合的算术骨架 $(NN, +, times)$，#strong[绝不能等同于集合论中抽离了全部运算结构的纯基数“可数集”（$aleph_0$）]。单凭双射意义下的“可数”连素数都无从定义；即便同样是可数集且具备唯一分解的多项式环 $FF_2 [t]$（反例 B.2）或边缘密度与素数一致的可数子集（稀疏删除集合，反例 B.1），也会违背未放宽的熵公设。此外，这一认识论转换#emph[并不]改变 $Pi_1$ 陈述在标准整数上的真值，它所能提示的仅是：未来若想将熵公设（或极小核心）从假设转化为定理，关键突破或许正源于一个能同时容纳平移与伸缩、又无需借助平均的新几何结构。

#show: start-appendix

= 符号与完整证明 <app:proofs>

== 信息论预备事实

以下经典事实见 Cover 与 Thomas [26, 第 2 章]。全文均采用自然对数，并约定 $0 ln 0 = 0$。
- #strong[相对熵（KL 散度）：] 对有限集上的概率分布 $P, Q$，$D(P || Q) = sum_x P(x) ln(P(x) \/ Q(x)) >= 0$。
- #strong[条件互信息：] $I(xi; eta | tau) = sum_t P(tau = t) D(P_((xi, eta) | t) || P_(xi | t) times.o P_(eta | t))$。
- #strong[对数和不等式与数据处理不等式：] 对非负数 $u_i$ 与正数 $v_i$，有 $sum_i u_i ln(u_i \/ v_i) >= (sum_i u_i) ln(sum_i u_i \/ sum_i v_i)$；因此将若干样本状态合并后相对熵不增。
- #strong[$chi^2$ 上界：] 由凹函数 $ln$ 的 Jensen 不等式，有 $D(P || Q) <= ln(1 + chi^2 (P || Q)) <= chi^2 (P || Q)$，其中 $chi^2 (P || Q) = sum_x (P(x) - Q(x))^2 \/ Q(x)$。

全文中 $phi(n)$ 专指欧拉函数，$psi(x)$ 专指 @eq:psi 定义的凸函数：
$ psi(x) = x ln x - x + 1 quad (x >= 0), quad psi(0) = 1. $
因 $psi''(x) = 1 \/ x > 0$（$x > 0$），$psi$ 在 $[0, infinity)$ 上严格凸，在 $x = 1$ 处取唯一零点 $psi(1) = 0$，在 $[0, 1]$ 上从 $1$ 严格递减至 $0$，在 $[1, infinity)$ 上严格递增至 $+infinity$。另记二元相对熵为 $d(a || b) = a ln(a \/ b) + (1 - a) ln((1 - a) \/ (1 - b))$。

== 引理 1（二元相对熵下界）

#lemma(num: "1")[
  对任意满足 $0 <= a <= 1$ 与 $0 < b < 1$ 的实数，有
  $ d(a || b) >= b psi(a / b) = a ln(a / b) - a + b. $
]

#proof[
  若 $a < 1$，令 $y = (1 - a) \/ (1 - b) > 0$。由基本不等式 $ln y >= 1 - 1 \/ y$，两边乘以 $1 - a > 0$ 得
  $ (1 - a) ln((1 - a) / (1 - b)) >= (1 - a) - (1 - b) = b - a. $
  若 $a = 1$，上式左端为 $0$，而右端 $b - 1 < 0$，不等式仍成立。两种情形均加上 $a ln(a \/ b)$ 即得结论。
]

== 定理 A 的证明

#proof[
  沿用定义 3.1 与 3.2 的记号。若 $K = 0$，按约定 $hat(I)_w (N) = +infinity$，结论平凡；以下设 $K > 0$。

  #strong[第一步.] 固定分片 $t$，设 $b_t > 0$。条件联合分布 $P_((xi, eta) | t)$ 是四格概率分别为 $(a_t, p_t - a_t, q_t - a_t, 1 - p_t - q_t + a_t)$ 的 $2 times 2$ 表，对应独立分布四格为 $(b_t, p_t (1 - q_t), (1 - p_t) q_t, (1 - p_t)(1 - q_t))$。将后三格合并并应用数据处理不等式，得
  $ D_t = D(P_((xi, eta) | t) || P_(xi | t) times.o P_(eta | t)) >= d(a_t || b_t). $
  （若 $b_t = 1$，则迫使 $p_t = q_t = a_t = 1$，左端为 $0$，而 $b_t psi(a_t \/ b_t) = psi(1) = 0$，下述不等式依然成立。）

  #strong[第二步.] 对 $0 < b_t < 1$ 应用引理 1，有 $d(a_t || b_t) >= b_t psi(a_t \/ b_t)$。对于 $b_t = 0$ 的分片，必有 $p_t = 0$ 或 $q_t = 0$，进而 $a_t <= min(p_t, q_t) = 0$，此类分片对 $I$ 贡献非负、对 $R$ 贡献为 $0$。因此
  $ I = sum_t P(t) D_t >= sum_(t: b_t > 0) P(t) b_t psi(a_t / b_t). $

  #strong[第三步.] 对 $b_t > 0$ 的分片置归一化权重 $omega_t = P(t) b_t \/ K$，则 $omega_t > 0$ 且 $sum_t omega_t = 1$。由 $psi$ 的凸性与 Jensen 不等式，
  $ sum_(t: b_t > 0) omega_t psi(a_t / b_t) >= psi(sum_(t: b_t > 0) omega_t (a_t / b_t)) = psi(1 / K sum_t P(t) a_t) = psi(R / K), $
  其中第二等号用及 $b_t = 0$ 时 $a_t = 0$。两边同乘 $K$ 得 $I >= K psi(R \/ K)$，即 $hat(I)_w (N) >= psi(R \/ K)$。

  若 $hat(I)_w (N) < 1$，则 $psi(R \/ K) < 1 = psi(0)$，故 $R > 0$，从而存在 $n in Omega_N$ 使 $p = n$ 与 $q = N - n$ 皆为与 $N$ 互素的素数。此外因 $psi$ 在 $[0, 1]$ 上严格递减，由 $psi(R \/ K) <= hat(I)_w (N)$ 可得 $R \/ K >= x(hat(I)_w (N))$（$R \/ K >= 1$ 时平凡），即 $r^*(N) = R phi(N) >= x(hat(I)_w (N)) K_w (N) phi(N)$。
]

== 引理 K（预测接触率的渐近公式） <app:lemmaK>

#lemma(num: "K")[
  设 $w = w(N) -> infinity$，且 $W = product_(p <= w) p <= (ln N)^3$。则
  $ K_w (N) phi(N) = (1 + o(1)) frak(S)_w (N) N / (ln N)^2, quad frak(S)_w (N) = product_(p <= w\ p divides.not N) (1 - 1 / (p - 1)^2) product_(p divides N) p / (p - 1), $
  且当 $w >= 3$ 时截断误差满足 $1 <= frak(S)_w (N) \/ frak(S)(N) <= exp(2 \/ (w - 1))$。
]

#proof[
  引理依赖 Siegel–Walfisz 定理（见 Davenport [25]）：对任意固定 $A > 0$，在 $q <= (ln x)^A$ 且 $gcd(a, q) = 1$ 上一致地有 $pi(x; q, a) = "li"(x) \/ phi(q) + O_A (x exp(-c_A sqrt(ln x)))$，其中 $"li"(x) tilde x \/ ln x$。记 $g = gcd(N, W)$，$M$ 为整除 $N$ 且大于 $w$ 的素因子乘积，则 $gcd(M, W) = 1$。

  #emph[(i) 分片基数.] 若 $gcd(t, g) > 1$ 则 $Omega_(N,t) = emptyset$。否则，$n equiv t (op("mod") W)$ 且 $gcd(n, N) = 1$ 等价于 $n equiv t (op("mod") W)$ 且 $gcd(n, M) = 1$。由容斥原理与中国剩余定理，
  $ |Omega_(N,t)| = sum_(d divides M) mu(d) (N / (d W) + O(1)) = N / W dot (phi(M)) / M + O(2^(omega(N))). $
  因 $2^(omega(N)) = N^(o(1))$ 而 $N \/ W >= N \/ (ln N)^3$，相对误差为 $o(1)$。结合 $phi(N) \/ N = (phi(g) \/ g)(phi(M) \/ M)$，对一切非空片一致地有 $P(t) = (1 + o(1)) (1 \/ W)(g \/ phi(g))$。

  #emph[(ii) 分片素数比例.] 若 $gcd(t, W) = 1$，则 $Omega_(N,t)$ 中素数个数为 $pi(N - 1; W, t) - O(omega(N))$。由 Siegel–Walfisz 定理，一致地有
  $ p_t = (1 + o(1)) (W / phi(W)) (M / phi(M)) (1 / ln N). $
  同理，当 $gcd(N - t, W) = 1$ 时 $q_t$ 具有相同渐近。若 $gcd(t, W) > 1$（且 $gcd(t, g) = 1$），则存在素数 $p <= w$ 整除片内全部元素，故片内至多含素数 $p$ 本身，即 $p_t <= 1 \/ |Omega_(N,t)|$；对 $gcd(N - t, W) > 1$ 的 $q_t$ 同理。

  #emph[(iii) 分片求和.] 称满足 $gcd(t(N - t), W) = 1$ 的分片为“好片”，其余为“坏片”。坏片对 $K_w (N)$ 的总贡献至多 $sum_t P(t) \/ |Omega_(N,t)| <= W \/ phi(N) = o((ln N)^(-2))$。好片个数为 $G = product_(p <= w, p divides N) (p - 1) product_(p <= w, p divides.not N) (p - 2)$。于是
  $ K_w (N) (ln N)^2 = (1 + o(1)) G dot 1 / W dot g / phi(g) dot (W / phi(W))^2 (M / phi(M))^2. $
  两边同乘 $phi(N) \/ N = (phi(g) \/ g)(phi(M) \/ M)$，得 $K_w (N) phi(N) (ln N)^2 \/ N = (1 + o(1))(G W \/ phi(W)^2)(M \/ phi(M))$。逐素数核验：对 $p <= w, p divides N$ 得 $p \/ (p - 1)$；对 $p <= w, p divides.not N$ 得 $(p - 2)p \/ (p - 1)^2 = 1 - (p - 1)^(-2)$；而 $M \/ phi(M)$ 补足 $p > w, p divides N$ 的因子 $p \/ (p - 1)$。乘积恰好等于 $frak(S)_w (N)$。

  #emph[(iv) 截断误差.] 有 $frak(S)_w (N) \/ frak(S)(N) = product_(p > w, p divides.not N) (1 - (p - 1)^(-2))^(-1)$。因 $sum_(p > w) (p - 1)^(-2) <= sum_(m >= w) m^(-2) <= 1 \/ (w - 1)$，结合 $(1 - x)^(-1) <= e^(2x)$（$0 <= x <= 1\/2$）即得上界 $exp(2 \/ (w - 1))$。
]

== 定理 B 的证明

#proof[
  设公设 $E$ 成立，即 $hat(I)_(w(N)) (N) -> 0$。由定理 A，$0 <= psi(R \/ K) <= hat(I)_(w(N)) (N) -> 0$。因 $psi$ 连续、在 $x = 1$ 处有唯一零点且 $lim_(x -> infinity) psi(x) = +infinity$，故必有 $R \/ K -> 1$。再结合 $w(N) = max(1, floor(log_2 floor(log_2 N)))$ 满足引理 K 的条件（$W < 4^(w) <= (log_2 N)^2 <= (ln N)^3$ 且 $w(N) -> infinity$），得到
  $ r^*(N) = R phi(N) = (1 + o(1)) K_(w(N)) (N) phi(N) = (1 + o(1)) frak(S)_(w(N)) (N) N / (ln N)^2 = (1 + o(1)) frak(S)(N) N / (ln N)^2. $
  最后因 $r(N) - r^*(N) in \{0, 1\}$ 而 $frak(S)(N) N \/ (ln N)^2 -> infinity$，$r(N)$ 具有相同渐近主项。
]

== 命题 C 与命题 C′ 的证明

#proof[
  #strong[命题 C.] 左端两个不等号即定理 A 证明的第二、三步。对右端，考虑满足 $0 < p_t, q_t < 1$ 的分片，应用 A.1 的 $chi^2$ 上界。记 $delta = a_t - b_t$，则 $2 times 2$ 表四格偏差依次为 $delta, -delta, -delta, delta$，故
  $ chi_t^2 = delta^2 (1 / (p_t q_t) + 1 / (p_t (1 - q_t)) + 1 / ((1 - p_t) q_t) + 1 / ((1 - p_t)(1 - q_t))) = (delta^2) / (p_t (1 - p_t) q_t (1 - q_t)) = ((a_t - b_t)^2) / (b_t (1 - p_t)(1 - q_t)). $
  若 $p_t in \{0, 1\}$ 或 $q_t in \{0, 1\}$，则 $xi$ 或 $eta$ 在该片内为常数，必有 $a_t = b_t$ 且 $D_t = 0$（例如 $N = 8, w = 3, t = 3$ 片仅含 $\{3\}$，直接代入 $chi^2$ 会导致 $0 \/ 0$，须予排除）。按 $P(t) \/ K$ 加权求和即得命题 C。

  #strong[命题 C′.] 记 $g(x, y) = x ln(x \/ y) - x + y$（约定 $0 ln 0 = 0$，故 $g(0, y) = y$）。每片的相对熵 $D_t$ 恰为四格的 $g$ 之和，拆出 $(1, 1)$ 格得 $D_t = g(a_t, b_t) + U_t$，其中 $U_t >= 0$ 为其余三格之和。当 $R, K > 0$ 时，由 $nu_t = P(t) a_t \/ R$、$mu_t = P(t) b_t \/ K$ 与 $s = R \/ K$，在 $P(t) a_t > 0$（必有 $b_t > 0$）的分片上展开 $ln(a_t \/ b_t) = ln(nu_t \/ mu_t) + ln s$，按 $P(t) \/ K$ 加权求和得
  $ 1 / K sum_t P(t) g(a_t, b_t) = s sum_t nu_t ln(nu_t / mu_t) + s ln s - s + 1 = psi(s) + s D(nu || mu), $
  从而精确确立式 @eq:decomp-Cprime：$hat(I)_w (N) = psi(s) + J_w (N) + U_w (N)$（其中 $U_w (N) = (1 \/ K) sum_t P(t) U_t >= 0$）。

  进一步假设所有非空分片均满足 $p_t, q_t <= 1\/2$。令 $delta_t = a_t - b_t$，其余三格偏差依次为 $-delta_t, -delta_t, delta_t$。由 $0 <= a_t <= min(p_t, q_t)$ 及 $0 <= b_t = p_t q_t <= min(p_t, q_t)$，有 $|delta_t| <= min(p_t, q_t) <= 1\/2$。因此其余三格的参考概率满足：
  $ p_t (1 - q_t) >= p_t / 2 >= |delta_t| / 2, quad (1 - p_t) q_t >= q_t / 2 >= |delta_t| / 2, quad (1 - p_t)(1 - q_t) >= 1 / 4 >= |delta_t| / 2. $
  对参考概率为正的格子应用 $g(x, y) <= (x - y)^2 \/ y$（由 $ln z <= z - 1$ 立得；参考概率为零时因边际相同必有 $delta_t = 0$，该格贡献为 $0$），每格贡献不超过 $2 |delta_t|$，故 $0 <= U_t <= 6 |a_t - b_t|$。加权求和并利用 $P(t) (a_t - b_t) \/ K = s nu_t - mu_t$、三角不等式与 Pinsker 不等式 [50]，得到
  $ 0 <= U_w (N) <= 6 sum_t |s nu_t - mu_t| <= 6 (|s - 1| + sum_t |nu_t - mu_t|) <= 6 (|s - 1| + sqrt(2 D(nu || mu))). $
  由此配合 $psi(s) >= 0, J_w (N) = s D(nu || mu) >= 0$：若 $hat(I)_(w(N)) (N) -> 0$，则由 $0 <= psi(s) <= hat(I)$ 得 $s -> 1$，再由 $s D(nu || mu) <= hat(I)$ 得 $D(nu || mu) -> 0$；反之，若 $s -> 1$ 且 $D(nu || mu) -> 0$，则 $psi(s), J_w, U_w$ 皆趋于 $0$，从而 $hat(I)_(w(N)) (N) -> 0$。上述全部结果（含无微积分初等 Pinsker 证明 `pinsker_finset`：由核不等式 $3(x - y)^2 <= (2 x + 4 y) g(x, y)$ 结合 Cauchy–Schwarz 证得）均已在 `GoldbachEntropy/Decomp.lean` 中完成 Lean 4 形式化验证。
]

== 命题 D 的证明梗概（条件于 HL-AP）

#proof(title: "证明梗概")[
  取 $w = w(N)$，于猜想 HL-AP 中置 $q = W <= (ln N)^3$ 与 $A = 3$。
  - #emph[好片（$gcd(t(N - t), W) = 1$）：] 将 HL-AP 给出的计数除以 $|Omega_(N,t)|$（引理 K (i)），并与引理 K (ii) 所得 $b_t = p_t q_t$ 相除，得
    $ a_t / b_t = (1 + o(1)) product_(p divides.not W) beta_p (N) dot (phi(M)) / M = (1 + o(1)) product_(p > w, p divides.not N) (1 - 1 / (p - 1)^2) = 1 + epsilon_t, $
    其中 $epsilon_t = o(1) + O(1 \/ w)$ 关于 $t$ 一致（HL-AP 计数与互素限制之间至多差 $n = p$ 一项，可忽略）。又 $p_t, q_t -> 0$，故好片对命题 C 上界的总贡献不超过 $(1 + o(1)) max_t epsilon_t^2 -> 0$。
  - #emph[坏片：] 至少一侧（不妨设 $n$ 侧）全体被某素数 $p_0 <= w$ 整除，故 $p_t <= 1 \/ |Omega_(N,t)|$。若 $a_t = 0$，则 $(a_t - b_t)^2 \/ b_t = b_t <= p_t <= 1 \/ |Omega_(N,t)|$。若 $a_t > 0$，则必有 $n = p_0$ 且 $N - p_0$ 为素数，此时 $a_t = p_t = 1 \/ |Omega_(N,t)|$；对于充分大 $N$，另一侧必为好片（否则 $N <= 2w$ 矛盾），由引理 K (ii) 有 $q_t >> 1 \/ ln N$，故 $(a_t - b_t)^2 \/ b_t <= a_t^2 \/ b_t + b_t = (|Omega_(N,t)| q_t)^(-1) + b_t << ln N \/ |Omega_(N,t)|$。求和除以 $K$（利用 $K >= (1 + o(1)) 2 C_2 \/ (ln N)^2$）得坏片贡献 $O(W (ln N)^3 \/ phi(N)) = O(W (ln N)^3 ln ln N \/ N) -> 0$。

  综上 $hat(I)_(w(N)) (N) -> 0$。（称此为“梗概”，系因 HL-AP 中 $o(1)$ 一致性及坏片边缘远离 $1$ 的细节未逐行形式化。）
]

== 稀疏删除集合的构造与证明 <app:sparse>

#proof[
  由 Selberg 上界筛法 [9]，对偶数 $N$ 有 $r(N) << frak(S)(N) N \/ (ln N)^2$ 且 $frak(S)(N) << ln ln N$，故 $r(N) << N ln ln N \/ (ln N)^2$。定义超指数序列 $N_1 = 10, N_(k+1) = 2^(N_k)$，对每个 $k$ 令 $D_k = \{q "素数" : N_k \/ 2 <= q < N_k, N_k - q "素数"\}$，置 $A = cal(P) \\ union.big_k D_k$。
  1. #emph[$N_k$ 无表示：] 若 $N_k = p + q$ 且 $p <= q$ 属 $A$，则 $N_k \/ 2 <= q < N_k$ 且 $N_k - q = p$ 为素数，故 $q in D_k$，矛盾。
  2. #emph[一阶密度保持：] 对 $x >= 10$，取 $k = max\{j : N_j \/ 2 <= x\}$。区间 $[1, x]$ 内被删元素全在 $D_1 union dots.c union D_k$ 中。其中 $|D_k| <= r(N_k) << x ln ln x \/ (ln x)^2$（因 $N_k <= 2x$），而 $sum_(j < k) |D_j| <= sum_(j < k) N_j <= 2 N_(k-1) <= 2 log_2 (2x)$。因此 $pi(x) - pi_A (x) << x ln ln x \/ (ln x)^2$，即 $pi_A (x) = pi(x)(1 + O(ln ln x \/ ln x))$；固定模数 $q$ 下各互素余数类同理有 $pi_A (x; q, a) = pi(x; q, a)(1 + O_q (ln ln x \/ ln x))$。
  3. #emph[违反熵公设：] 因定理 A 对任意集合成立，由 (1) 得对一切 $k$ 与 $w$ 皆有 $hat(I)_w^A (N_k) >= 1$，故 $A$ 违反 $E'$ 与 $E$。
]

== 每个 $hat(I)_(w(N)) (N) < 1$ 的有限可判定性 <app:decidability>

#proof[
  函数 $w(N) = max(1, floor(log_2 floor(log_2 N)))$ 仅需整数位运算。对给定 $N$ 与 $w$，所有 $P(t), p_t, q_t, a_t, b_t$ 均为有理数，且 $K$ 为有理数（若 $K = 0$ 则 $hat(I) = +infinity$ 直接判定）。假设 $K > 0$，则 $I$ 为有限和 $sum_i c_i ln r_i$（$c_i, r_i in QQ_(>0)$），故 $I = ln alpha$，其中 $alpha = product_i r_i^(c_i)$ 为正实代数数。若 $I = K$，则 $alpha = e^K$；但由 Lindemann 定理，非零有理数 $K$ 使 $e^K$ 为超越数，矛盾。因此恒有 $hat(I)_(w(N)) (N) != 1$，逐步提高有理区间逼近精度必能在有限步内停机判定 $hat(I)_(w(N)) (N) < 1$ 或 $> 1$。

  在一阶算术语言中，用有理逼近写出 $I_(w(N)) (N) < K_(w(N)) (N)$ 带有一个无界存在量词（“存在精度使上界小于 $K$”），故“$forall N >= N_*, hat(I)_(w(N)) (N) < 1$”在语法上属 $Pi_2$；而在能证明 Lindemann 定理从而确保该判定过程总停机的系统（如 ZFC 或相应 PA 扩充；不含归纳法的极弱系统 $Q$ 不够）中，它等价于 $Pi_1$ 陈述。
]

== 命题 E 的证明 <app:slim>

#proof[
  沿用 $d_(-)(a || b) = d(a || b) dot bb(1)[a < b]$ 与 $psi^(-)(x) = psi(x) dot bb(1)[x < 1]$。

  #strong[(a) 单侧下界与严格削弱见证.] 若 $a >= b$，$d_(-)(a || b) = 0 <= D_t$；若 $a < b$，由数据处理不等式有 $d_(-)(a || b) = d(a || b) <= D_t$。加权求和除以 $K$ 得 $hat(I)_w^(-) (N) <= hat(I)_w (N)$。再证对一切 $0 < c <= 1$ 有 $R ln c + K - c K <= I^(-)$：当 $a_t < b_t$ 时，分别对 $(a_t, b_t)$ 取参数 $c$、对 $(1 - a_t, 1 - b_t)$ 取参数 $1$，得 $a_t ln c + b_t - c b_t <= d(a_t || b_t) = d_(-)(a_t || b_t)$；当 $a_t >= b_t$ 时，因 $0 < c <= 1$ 有 $ln c <= 0$ 且 $ln c <= c - 1$，故 $a_t ln c + b_t - c b_t <= b_t ln c + b_t - c b_t <= 0 = d_(-)(a_t || b_t)$。逐片加权求和即得。在 $K > 0$ 时，若 $R = 0$ 令 $c -> 0^+$ 得 $K <= I^(-)$ 即 $psi^(-)(0) = 1 <= hat(I)^(-)$；若 $0 < R < K$ 取 $c = R \/ K$ 得 $psi^(-)(R \/ K) <= hat(I)^(-)$；若 $R >= K$ 则 $psi^(-)(R \/ K) = 0 <= hat(I)^(-)$。

  在 $N = 10, w = 1$ 时，$Omega_(10) = \{1, 3, 7, 9\}$，此时 $p = q = a = 1\/2, b = 1\/4, R \/ K = 2$。因 $a >= b$ 故 $hat(I)_1^(-) (10) = 0 < 1$；而完整双侧互信息为 $hat(I)_1 (10) = (ln 2) \/ (1\/4) = 4 ln 2 > 1$（由 $ln(1\/2) < 1\/2 - 1$ 得 $ln 2 > 1\/2$）。

  #strong[(b) $w = 1$ 下 $K_1 (N) > 0$ 与预算余量界.] 设 $N >= 3$，则 $N - 1 >= 2$ 必有素因子 $p$。因 $p <= N - 1 < N$ 且 $p divides (N - 1)$，必有 $gcd(p, N) = 1$（否则 $p divides 1$ 矛盾），同时 $gcd(N - p, N) = 1$。故 $p in Omega_N$ 为素数且 $N - p in Omega_N$ 满足 $N - (N - p) = p$ 为素数，从而 $p_1 > 0, q_1 > 0$，$K_1 (N) = p_1 q_1 > 0$。

  对 $0 <= a <= 1, 0 < b < 1$，当 $a < b$ 时由 $chi^2$ 上界得 $d(a || b) <= (a - b)^2 \/ b + (b - a)^2 \/ (1 - b) = (a - b)^2 \/ (b(1 - b))$，除以 $b$ 得 $d_(-)(a || b) \/ b <= (1 - a \/ b)^2 \/ (1 - b)$（$a >= b$ 时左端为 $0$）。若 $0.66 <= a \/ b <= 1$ 且 $0 < b <= 0.1$，则上式不超过 $(0.34)^2 \/ 0.9 = 0.1156 \/ 0.9 < 1 \/ 7$。

  #strong[(c) 与约化表示存在性的双向等价.] 由 (a)(b) 得 $hat(I)_1 (N) < 1 ==> hat(I)_1^(-) (N) < 1 ==> psi^(-)(R \/ K_1) < 1$。对任意 $x >= 0$：$x = 0$ 时 $psi^(-)(0) = 1$；$0 < x < 1$ 时 $ln x < 0$ 故 $psi^(-)(x) = x ln x - x + 1 < 1$；$x >= 1$ 时 $psi^(-)(x) = 0 < 1$。故 $psi^(-)(R \/ K_1) < 1 <==> R \/ K_1 > 0 <==> R > 0 <==> r^*(N) > 0$。
]

== 定理 A\* 的证明（一般 $k$ 分量构型） <app:Astar>

#proof[
  沿用第 @sec:general 节记号。固定构型 $cal(L) = (L_1, dots, L_k)$、非空有限样本集 $S$、分辨率 $W >= 1$ 与正边缘独立参考模型 $Q$。对每一非空分片 $t$，记 $b_t = Q(xi_1 = dots = xi_k = 1 | t) in (0, 1)$ 与 $a_t = P(xi_1 = dots = xi_k = 1 | t) in [0, 1]$，则 $K_(cal(L)) = sum_t P(t) b_t$，$R_(cal(L)) = sum_t P(t) a_t$。

  将状态空间 $\{0, 1\}^k$ 的 $2^k$ 个状态按事件 $E = \{xi_1 = dots = xi_k = 1\}$ 及其补集 $E^c$ 合并为两格。由数据处理不等式（在 Lean 中 `dBin_le_klDiv` 直接由基本不等式 `key` 在 $E$ 与 $E^c$ 上分别求和证得），有 $D(P_(xi | t) || Q(dot | t)) >= d(a_t || b_t)$。再由引理 1 得 $d(a_t || b_t) >= b_t psi(a_t \/ b_t)$；对一般分布若出现边界情形 $b_t = 0$（则 $a_t > 0$ 时 $D = +infinity$，$a_t = 0$ 时贡献为 $0$）或 $b_t = 1$（则 $a_t < 1$ 时 $D = +infinity$，$a_t = 1$ 时 $psi(1) = 0$），不等式仍成立。其余步骤与定理 A 第三步完全相同：应用 Jensen 不等式得 $D(P || Q | tau) >= K_(cal(L)) psi(R_(cal(L)) \/ K_(cal(L)))$，除以 $K_(cal(L)) > 0$ 即得 $hat(I)_(cal(L)) >= psi(R_(cal(L)) \/ K_(cal(L)))$。若 $hat(I)_(cal(L)) < 1$，则 $R_(cal(L)) > 0$，故必存在 $n in S$ 使得所有 $L_i (n)$ 同时为素数。若沿序列 $K_(cal(L)) > 0$ 且 $hat(I)_(cal(L)) -> 0$，则由 $psi$ 的连续性与唯一零点 $x = 1$ 即得 $R_(cal(L)) \/ K_(cal(L)) -> 1$。
]

== 命题 F 的证明（几乎所有偶数上的无条件熵渐近） <app:almostall>

#proof[
  设 $X$ 充分大，使区间 $[X, 2 X]$ 内恒有 $w(N) >= 3$ 与 $W(N) >= 6$。记 $L = ln X$、$epsilon = (ln L) \/ L$，并设 $A > 0$ 固定。证明依托 Salmensuu（2022）[78, 定理 1.4] 与 Siegel–Walfisz 定理 [79, 推论 11.19] 分五步完成。

  #strong[第一步：从模数均值取出慢增模数 $W(N)$.] 对正整数 $d$ 及既约余数代表 $a, b in \{1, dots, d - 1\}$（$gcd(a b, d) = 1$），记 $F = d n + a + b$，并以 $frak(S)_d (F)$ 表示仅保留 $p divides.not d$ 的局部因子乘积：
  $ frak(S)_d (F) = product_(p divides.not d \ p divides.not F) (1 - 1 / (p - 1)^2) product_(p divides.not d \ p divides F) (1 + 1 / (p - 1)). $
  定义误差项
  $ E_d (a, b, n) = sum_(i + j = n \ i, j >= 1) Lambda(d i + a) Lambda(d j + b) - (d^2) / (phi(d)^2) frak(S)_d (F) n. $
  取 $Y = ceil(2 X)$、$Z = ceil(2 L^3)$。对任一固定 $B > 0$，当 $X$ 充分大时 $Z <= sqrt(Z Y) \/ (ln Y)^(2 C(B))$ 对定理要求的常数 $C(B)$ 成立，Salmensuu [78, 定理 1.4] 给出
  $ sum_(d <= Z) max_a sum_b sum_(n <= Y) |E_d (a, b, n)| <<_B Y^2 Z^2 (ln Y)^(-B). $
  将 $max_a$ 放宽为 $sum_a$ 至多再乘 $Z$，故满足 $|E_d (a, b, n)| > X \/ L^5$ 的四元组 $(d, a, b, n)$ 个数为 $O_B (X L^(14 - B))$。每个四元组仅指定唯一一个整数 $F = d n + a + b$；取 $B = A + 16$ 并剔除这些例外偶数（共至多 $O_A (X \/ L^A)$ 个），因 $W(N) <= (ln N)^3 <= Z$，其余全部偶数 $N in [X, 2 X]$ 在模数 $d = W(N)$ 下的所有既约余数对均同时满足 $|E_d (a, b, n)| <= X \/ L^5$。

  #strong[第二步：去对数权与端点校准.] 固定上述非例外偶数 $N$，置 $d = W(N)$。对好片（$gcd(t(N - t), d) = 1$），取代表元 $1 <= a, b < d$ 并令 $n = (N - a - b) \/ d asymp N \/ d$。主项 $(d^2 \/ phi(d)^2) frak(S)_d (N) n$ 至少为常数乘 $X \/ L^3$（因 $frak(S)_d (N)$ 在偶数上具一致正下界）。端点项 $i = 0$ 或 $j = 0$（对应加数 $< d$）的加权贡献仅 $O(L ln L)$；指数 $>= 2$ 的素数幂加权代价为 $O(sqrt(X) L^3)$；任一加数 $< X \/ L^9$ 的双端加权与无权贡献分别为 $O(X \/ L^7)$ 与 $O(X \/ L^9)$；约化样本至多另排除一个对角表示 $p = q = N \/ 2$。其余素数对的权重 $(ln p)(ln q)$ 一致为 $(ln N)^2 (1 + O(epsilon))$。由此得好片实际配对数
  $ c_t = |Omega_(N,t)| a_t = (N d) / (phi(d)^2 (ln N)^2) frak(S)_d (N) (1 + O(epsilon)). $

  #strong[第三步：独立预测值与单侧边际界.] 令 $M$ 为整除 $N$ 且大于 $w$ 的不同素数之积，$f = phi(M) \/ M$。由容斥原理（同引理 K），对一切非空片一致有 $m_t = |Omega_(N,t)| = (N f \/ d) + O(2^(omega(N))) = (N f \/ d)(1 + O(1 \/ L))$（其中 $2^(omega(N)) = N^(o(1))$ 且 $M \/ phi(M) << ln L$）。对好片，分别应用 Siegel–Walfisz 定理 [79, 推论 11.19] 与分部求和计数两侧素数（剔除整除 $N$ 的素数仅差 $O(omega(N))$ 项），得
  $ p_t, q_t = d / (phi(d) f ln N) (1 + O(1 / L)), quad e_t = m_t b_t = (N d) / (phi(d)^2 f (ln N)^2) (1 + O(1 / L)). $
  因 $d \/ (phi(d) f) = d M \/ phi(d M) << ln L$，两侧边际皆为 $O(epsilon)$；坏片中不与 $d$ 互素的一侧至多含一个素数，边际 $<= 1 \/ m_t$（此步无需排除例外偶数，同时验证了命题 C′ 的边际前提）。在好片上，$f$ 恰抵消 $frak(S)_d (N)$ 中 $p > w, p divides N$ 的全部因子，故
  $ x_t = a_t / b_t = c_t / e_t = f frak(S)_d (N) (1 + O(epsilon)) = rho_w (N) + O(epsilon). $

  #strong[第四步：合并好片与坏片.] 好片个数为 $product_(p divides d, p divides N)(p - 1) product_(p divides d, p divides.not N)(p - 2)$，由引理 K 知 $K >> L^(-2)$。在好片上，$0 <= 1 - rho_w (N) <= sum_(m >= w) m^(-2) = O(1 \/ w)$ 且 $epsilon << 1 \/ w$，由中值定理（$|psi'(x)| = |ln x| = O(1 \/ w)$）得 $psi(x_t) = psi(rho_w (N)) + O(epsilon \/ w)$；其余三格应用 $g(u, v) <= (u - v)^2 \/ v$ 得
  $ U_t <= b_t (x_t - 1)^2 (q_t / (1 - q_t) + p_t / (1 - p_t) + (p_t q_t) / ((1 - p_t)(1 - q_t))) = O(b_t epsilon / w^2). $
  在坏片上，至少一侧边际不超过 $1 \/ m_t$，故 $a_t, b_t <= 1 \/ m_t$ 且单片互信息不超过该侧二元熵 $<= (1 + ln m_t) \/ m_t$。所有坏片加权除以 $K$ 后的总贡献为 $O(d L^3 \/ phi(N)) = o(epsilon \/ w)$。合并两类分片即得
  $ hat(I)_(w(N)) (N) = psi(rho_(w(N)) (N)) + O(epsilon / w(N)) = O(1 / w(N)^2), $
  其中最后一步利用了 $psi(1 - z) = O(z^2)$ 与 $epsilon \/ w = O(1 \/ L) = o(1 \/ w^2)$。

  #strong[第五步：分布项 $J$ 的单独估计.] 汇总好片比值与坏片界得 $s = R \/ K = rho_w (N) + O(epsilon) -> 1$。利用恒等式 $J_(w(N)) (N) = (1 \/ K) sum_t P(t) g(a_t, s b_t)$：好片上 $g(a_t, s b_t) <= b_t (x_t - s)^2 \/ s = O(b_t epsilon^2)$；坏片若 $b_t > 0$ 则 $b_t >= 1 \/ m_t^2$，故 $g(a_t, s b_t) = O((1 + ln m_t) \/ m_t)$。加权除以 $K$ 得 $J_(w(N)) (N) = O(epsilon^2)$。
]

= 反例构造与纯筛法边界分析 <app:counterexamples>

== 稀疏删除集合

按附录 A.8 构造集合 $A subset.eq cal(P)$：在超指数稀疏偶数 $N_1 = 10, N_(k+1) = 2^(N_k)$ 上删光所有满足 $N_k \/ 2 <= q < N_k$ 且 $N_k - q in cal(P)$ 的素数 $q$。集合 $A$ 在一阶密度与任意固定模数的余数类主项上均与素数集完全一致（尽管误差项较素数大），却在无穷多个 $N_k$ 上没有任何两数之和表示，从而使 $hat(I)_w^A (N_k) >= 1$。这严格证明了：凡仅依赖均值密度或固定模数主项的统计公设，均不足以排除哥德巴赫反例；逐点性不可或缺。

== 二元域多项式环 $FF_2 [t]$ 中的低次反例

在多项式环 $FF_2 [t]$ 中，不可约多项式对应素数。类比整数中的范围限制 $1 <= n <= N - 1$，限定两个不可约加数的次数均不超过 $deg(N)$（若无此限，则存在高次抵消表示 $t^2 + t = (t^3 + t + 1) + (t^3 + t^2 + 1)$）。在此限制下，次数不超过 $2$ 的不可约多项式仅有 $t, t + 1, t^2 + t + 1$ 三个，两两之和无法生成 $N = t^2 + t$。将第 @sec:entropy 节的定义直接移植过去，定理 A 同样给出该点剩余信息量至少为 $1$，排除了“熵公设对一切对象无条件成立”的强版本。

关于函数域上的渐近正面结果，已有文献均要求#emph[奇特征且 $q$ 足够大]：Bender（2014）[17] 证明了固定次数 $n$ 且 $q$ 相对于 $n$ 充分大（$q -> infinity$ 极限）的二元哥德巴赫类比；Sawin 与 Shusterman（2022）[18, Remark 1.2] 证明了当 $q$ 为奇素数 $p$ 的幂且 $q > 685090 p^2$ 时，对所有次数成立孪生素数及哥德巴赫类比。特征为 $2$ 的 $FF_2 [t]$ 不在上述任何定理范围内，“$FF_2 [t]$ 在高次数下成立”目前尚无文献证明。

== Selberg 奇偶伪权重

若将定义 3.1 中的指示变量 $xi, eta$ 替换为仅依赖模 $W$ 同余类的示性函数，则弱化后的公设对真素数与 Selberg 偶奇偶性伪权重（$a_n = 1 + lambda(n)$）取完全相同的值，因而在逻辑上无法推出“存在真素数接触”。熵公设之所以能通过该检验，仅因其直接定义在 $xi = bb(1)[n "为素数"]$ 之上，这正是本文方法论意义上的根本假设所在。

== 余数通道对比与半素数因子分离指数

@tab:sieve-cmp 对比了传统纯筛法与本文熵公设在观测对象、切分尺度与奇偶分辨上的根本差异。

#figure(
  caption: [传统纯筛法与本文局部–整体熵公设的机制对比。],
  booktabs-table(
    columns: (1.0fr, 1.9fr, 2.0fr),
    header: ([比较维度], [传统纯筛法], [本文熵公设]),
    [观测对象], [单侧余数片内的总计数], [粗余数片内的联合接触比例 $a_t$],
    [切分尺度], [推向幂次模数 $d <= N^(1\/2)$（乃至猜想 $N^(1 - delta)$）], [仅取对数级分辨率 $W <= (ln N)^3$],
    [奇偶分辨力], [无法区分 $lambda = plus.minus 1$，仅能给出“素数 + 半素数”下界], [直接作用于素数示性变量，排除片内反相关错位],
    [逻辑得失], [每步无条件可证，但止步于陈氏“$1 + 2$”], [推演仅三步推出“$1 + 1$”，但将核心障碍写入公设],
  ),
) <tab:sieve-cmp>

从几何角度看，将 $\{1, dots, N - 1\}$ 视为模 $N$ 圆环，则 $n mapsto N - n$ 为沿竖直直径的对折。陈景润定理（1973）[5] 表明，对充分大的偶数 $N$，圆环上存在正比例素数 $p$ 其对折像必为素数或半素数 $q r$；因此若存在充分大的哥德巴赫反例，在陈氏筛选存活集上必呈“素数对半素数”的反相关错位（@fig:zipper(c) 右图）。

纯筛法无法跨过这一界限可从两方面观察：
1. #strong[渐近筛法的奇偶同构：] Bombieri 的渐近筛法 [9, 35] 严格证明，对一维序列 $a_n = 1 + lambda(n)$，即便在模 $d <= x^nu$（任意 $nu < 1$）上具备良好分布，仍不含任何素数。将该现象迁移至平移素数序列 $\{N - p\}$ 上属于分析数论界的标准奇偶启发式（需额外假设 $lambda$ 在 $\{N - p\}$ 上无系统相关性，本文未检索到将该具体序列证成定理的文献）：在纯余数片输入下无法区分真实素数与零接触伪权重，故纯筛法无法给出严格为正的素–素接触下界。
2. #strong[因子分离指数的临界墙：] 在加强版“$1 + 2$”问题中，若在 $N = p + q r$（$q < r$ 为素数且 $q > N^alpha$）下进一步要求 $q < r^epsilon$，一旦 $epsilon$ 降至临界值 $alpha \/ (1 - alpha)$（例如 $alpha = 1\/8$ 时为 $1\/7 approx 0.1429$，$alpha = 1\/3$ 时为 $0.5$），允许的半素数区间变空，“$1 + 2$”即退化为“$1 + 1$”。文献中通常采用无下限的“$1 + a$”写法（$epsilon = a - 1$）：近期预印本已无条件达 $epsilon = 0.699998$（Guo 等 [44]），在加权 Elliott–Halberstam 猜想 $upright("WEH")(0.999)$ 下达 $epsilon = 0.4$（李嘉旻、刘建亚 [39]）。然在极简线性筛模型（$alpha = 1\/3, theta = 1$）中，主项系数 $2 ln 2$ 与坏半素数上界系数 $2 ln((1 - beta) \/ beta)$ 恰于 $beta = 1\/3$（$epsilon = 0.5$）处精确抵消为 $0$。若不引入能耦合 $q r$ 乘法结构与 $N - n$ 对折的双线性估计，单侧筛法无法突破该临界点。

= 相关解析数论文献评述 <app:related>

== Tao 的熵递减论证

Tao（2016）[12] 在证明对数平均两点 Chowla 猜想时引入了“熵递减论证”（entropy decrement argument）：在任意充分长的尺度区间内，总能选出某个尺度，使一段连续 $lambda$ 值与该尺度素数余数间的互信息极小。其成功根源在于#strong[共享信息预算]：长度为 $H$ 的 $lambda$ 序列总熵不超过 $H ln 2$，各尺度增量之和受此上界约束。对比本文镜像情形（@tab:tao-cmp），每个偶数 $N$ 构成独立实验，彼此缺乏共享预算，故只能将“剩余信息趋于零”作为先验公设。与之相关的另一关键输入是 Matomäki–Radziwiłł（2016）[13] 关于几乎所有短区间内乘性函数抵消的定理。至于双线性估计突破奇偶障碍，目前仅在 $x^2 + y^4$ [10] 与 $x^3 + 2 y^3$ [11] 等特殊形式上成功。

#figure(
  caption: [Tao 熵递减论证与本文镜像熵公设的对比。],
  booktabs-table(
    columns: (1.0fr, 1.8fr, 1.8fr),
    header: ([比较项], [Tao（2016）熵递减], [本文熵公设]),
    [耦合方式], [平移：$n$ 与 $n + h$], [反射：$n$ 与 $N - n$],
    [观测对象], [Liouville 颜色 $lambda$], [素数示性函数 $bb(1)[n "为素数"]$],
    [成立语义], [对数平均、存在合适尺度], [对每个偶数 $N$ 逐点成立],
  ),
) <tab:tao-cmp>

== Bombieri–Vinogradov、GRH 与纯筛法

纯筛法本身仅在模 $d <= D$ 的余数片上实施容斥加权，其误差控制必须依赖外部分布定理。在广义黎曼猜想（GRH）下，每条互素余数类上的素数计数偏差不超过 $O(N^(1\/2) (ln N)^2)$ [25, 第 20 章]。然而对 $d = 1, dots, D$ 求绝对值误差之和后，总误差仍达 $O(D N^(1\/2) (ln N)^2)$；欲使其低于主项 $N \/ (ln N)^2$，仍须限制 $D <= N^(1\/2) \/ (ln N)^B$，即平均分布水平 $theta = 1\/2$——而无条件的 Bombieri–Vinogradov 定理（1965）[8] 早已提供该平均水平（常称“平均意义下的 GRH”）。

GRH 真正为筛法增添的两项改进在于：（1）排除可能存在的 Siegel 异常实零点，使非有效的隐含常数变为显式可计算常数，从而得到可与数值验证对接的具体阈值 $N_0$；（2）对每个单一模数 $d$ 单独成立，不留例外模数，从而在短区间筛法、指定模数筛法与例外集估计（Hardy–Littlewood 1924 [2]）中发挥关键作用。（注：2026 年 11 月 20 日，Levent Alpöge 公布了一个由 Claude 辅助完成的关于黎曼猜想与 Dirichlet $L$-函数 GRH 的 Lean 形式化证明公告 [27]；截至本文写作时尚未经过同行评审，故本文不将其视作已确立定理。）如 @tab:grh-cmp 所示，即使 GRH 成立，由于它仍仅约束单侧边际 $p_t, q_t$ 而不控制联合接触 $a_t$，GRH 与任何纯筛法的结合依旧无法突破奇偶障碍。

#figure(
  caption: [筛法、分布定理、GRH 与本文熵公设在余数通道图中的分工与界限。],
  booktabs-table(
    columns: (1.2fr, 1.35fr, 1.45fr, 1.5fr),
    header: ([工具或假设], [作用层], [可达结论], [本质局限]),
    [纯筛法], [余数片总计数容斥], [去除小素数倍合数], [同片内无法区分 $lambda = plus.minus 1$],
    [Bombieri–Vinogradov], [无条件平均水平 $theta = 1\/2$], [足以无条件证明陈氏“$1 + 2$”], [常数非有效；止于 $theta = 1\/2$；不管联合 $a_t$],
    [GRH], [逐片 $O(N^(1\/2) (ln N)^2)$ 显式界], [排除 Siegel 零点；每片单独可控], [求和仍为 $theta = 1\/2$；不管联合 $a_t$],
    [本文熵公设], [粗片内联合分布约束], [直接约束 $a_t$ 与 $b_t$ 之耦合], [将核心难点直接设为先验公设],
  ),
) <tab:grh-cmp>

== 三元哥德巴赫定理与 Parseval 共享预算

设 $S(alpha) = sum_(p <= N) (ln p) e^(2 pi i p alpha)$。圆法中三素数加权表示数等于 $integral_0^1 S(alpha)^3 e^(-2 pi i N alpha) dif alpha$。将 $[0, 1]$ 划分主弧与小弧后，Parseval 恒等式给出总能量预算 $integral_0^1 |S(alpha)|^2 dif alpha = sum_(p <= N) (ln p)^2 tilde N ln N$，故小弧贡献满足
$ |integral_("小弧") S(alpha)^3 e^(-2 pi i N alpha) dif alpha| <= max_("小弧") |S(alpha)| dot integral_0^1 |S(alpha)|^2 dif alpha. $
Vinogradov 的小弧估计使 $max |S(alpha)|$ 相对 $N$ 节省任意对数幂次，乘以预算 $N ln N$ 后仍低于主项 $N^2$ 量级。而在二元情形 $integral_0^1 S(alpha)^2 e^(-2 pi i N alpha) dif alpha$ 中，积分号内恰耗尽整个 $L^2$ 预算，失去可供乘以小因子的额外因子；但若对偶数 $N$ 求平方和（方差），同一预算仍足以控制绝大多数偶数，这正是 Chudakov–van der Corput–Estermann 定理 [29–31] 的分析根源。

== 带颜色接触面与 Chowla 型猜想

在讨论中曾考虑带颜色接触面 $C^plus.minus (N) = sum lambda(n) lambda(N - n)$ 或颜色条件互信息 $I(lambda(n); lambda(N - n) | n op("mod") W)$。此类量因 $lambda = plus.minus 1$ 各占约一半而无需小分母归一化，且能排除全蓝伪权重。然而，尽管 Polymath [16] 在推广 Elliott–Halberstam 猜想下建立了孪生素数与“几乎哥德巴赫（差不超过 $2$）”的析取，且有未同行评审预印本 [15] 探讨推广 Chowla 猜想与孪生素数的联系，目前尚未见从纯 $lambda$ 关联猜想推出二元哥德巴赫的已发表定理。因此，本文直接将公设表述于素数示性变量之上。

== 与 Green–Tao 伪随机转移原理的比较

Green 与 Tao（2008）[14] 证明素数含任意长等差数列的方法论与本文同构：先定义一组伪随机条件，证得满足该条件的任何正相对密度子集均含长等差数列（对应定理 A 对任意集合成立），再证明素数满足该条件。根本区别在于：等差数列仅涉有限复杂度关联，素数的伪随机控制得以无条件证明；而二元哥德巴赫与孪生素数属无限复杂度关联，本文未能证明熵公设对素数成立。

== 已有独立性启发式、均值结果与信息论文献

就数学实质而言，“扣除余数结构后镜像两侧近似独立”正是 Hardy–Littlewood（1923）[1] 与 Pólya（1959）[28] 启发式论证的核心，并在 Granville（1995）[23] 与 Banks–Ford–Tao（2019）[33] 的修正随机素数模型中得到系统发展。平均意义下的逼近结果除经典例外集估计 [6, 29–31] 外，还包括 Matomäki、Radziwiłł 与 Tao（2017）[32] 在短区间 $[X, X + H]$（$H >= X^(8\/33 + epsilon)$）内对大多数偶数建立的 $Lambda(n) Lambda(N - n)$ 渐近公式。信息论工具方面，Kontoyiannis（2007）[34] 用熵重构了 Chebyshev 型估计，Tao（2016）[12] 将熵递减用于对数平均两点 Chowla 猜想。在本文 2026 年 12 月的文献检索范围内，尚未见到将镜像条件互信息按预测接触率归一化并确立为先验公设的先例；然该改写本身并未创造跨越奇偶障碍的新分析工具，其价值在于清晰表述与精准定量标定。

== 二维放宽投影上的文献进展

补充第 @sec:compass 节中 @fig:twoaxes 两条放宽轴上的具体文献参数（注：标注“预印本”的 2026 年文献均未经同行评审）：
- #strong[横轴（Linnik 型问题 $N = p + q + 2^(k_1) + dots + 2^(k_K)$）：] Linnik（1953）[36] 证得存在常数 $K$；Heath-Brown 与 Puchta（2002）[37] 得无条件 $K = 13$、GRH 下 $K = 7$；Pintz 与 Ruzsa（2003, 2020）[42] 得无条件 $K = 8$、GRH 下 $K = 7$；近期预印本中，Johnston 与 Trudgian [38] 报告 GRH 下 $K = 6$，Huixi Li 与 Zhixin Liu [43] 报告无条件 $K = 6$、GRH 下 $K = 5$。
- #strong[纵轴（“$1 + a$”型问题 $N = p + r q, r <= q^(a - 1)$）：] 陈景润（1973）[5] 确立 $1 + 2$；近期预印本中，李嘉旻与刘建亚 [39] 报告无条件 $1 + 1.9$ 及加权 $upright("WEH")(0.999)$ 下 $1 + 1.4$；王建诏等 [40] 报告 $1 + 1.745928$（摘要称含相对形式化验证）；Guo 等 [44] 报告 $1 + 1.699998$ 与 $1 + 1.70$ 显式门槛（并引用 Zhu 的 $1 + 1.70845$）。此外，2026 年 12 月 23 日一篇未发表网络手稿（署名 Lemmata）声称在 GRH 及 $ln N >= 10^(12)$ 下获相当于 $1 + 1.99681$ 且两项位于 $(N\/4, 3N\/4)$ 之结果，未经同行评审。

只要 $a > 1$，右侧仍允许 $lambda = +1$ 的半素数，奇偶障碍并未被触及。

== 覆盖塔舞台上的相关几何与非交换构造

在更广泛的算术几何文献中，Bost 与 Connes（1995）[20] 构造了在逆温度 $beta = 1$ 处发生对称性自发破缺的量子统计系统；Connes 与 Consani（2014）[21] 提出“算术位点”以试图不预先依赖素数重建算术舞台；Borger（2009）[22] 则通过 $lambda$-环刻画“一元域” $FF_1$。本文仅借用其几何直观，不依赖这些框架中的具体定理。

== 算术张量几何（ATG）前沿预印本与哥德巴赫奇偶分水岭

2026 年 11 月至 12 月，围绕 Strassen（1988）[71] 的张量渐近谱理论，OpenAI 数学仓库与 Levent Alpöge 等相继公布了一批未经同行评审的前沿手稿与 Lean 形式化代码（统称“欧几里得张量几何”与“算术张量几何”［Arithmetic Tensor Geometry, ATG］[72]；关于两套公理与证明结构的独立学术梳理见 Eto [73] 与 Feng [74]），宣称将矩阵乘法复杂度下界推广至一系列丢番图与谱问题（包括 `abc` 猜想、Vojta 猜想、Beal 猜想、Schanuel 猜想及 Dedekind $zeta$ 函数的扩展黎曼猜想 ERH。注：截至本文写作时，其中部分 Lean 导出文件虽经独立编译复核，但顶层形式化题面对齐与完整同行评审尚未完成，故本文不将其视作已确立定理）。

从方法论结构看，ATG 与本文框架存在三处深层呼应：（1）#strong[脱离 $+1$ 扁平递推]：不沿一维整数轴作逐点归纳，而是将算术对象嵌入平面布点张量 $(T; y)$，沿张量幂 $T^(times.o N)$ 做渐近放大以消去 $o(N)$ 边界误差；（2）#strong[单调信息代价下界]：以平面站点凸包半周长（mean width）对跨站点共享索引定价，其“单脚局部线性映射不增价格”（张量限制单调性）与本文定理 A 依赖的数据处理不等式构成结构类比；（3）#strong[阿代尔局部–整体对账]：将经典大小–整除乘积公式推广为跨所有素数位 $v$ 与无穷位的张量比较不等式 $sum_v n_v Gamma_v (T) <= lambda h(T)$，以全局对数高度约束实数微扰 $L$ 与高次幂整除跳变 $G$（$Y = Z + G + L$）所能换取的局部降秩收益。

然而，上述手稿并未解决二元哥德巴赫猜想或孪生素数猜想，本文的四维放宽坐标系与奇偶分析恰好揭示了横亘其间的两道结构分水岭：
1. #strong[单侧零点界穿不透双侧奇偶墙：] 如第 @sec:compass 节及附录 C.2（@tab:grh-cmp）所示，即便 ERH/GRH 最终获证，其提供给筛法的仍是 $theta = 1\/2$ 水平的单侧余数分布控制，无法排除镜像两侧“素数对半素数”的拉链式反相关错位；
2. #strong[高次素数幂降秩与无平方因子 $plus.minus 1$ 奇偶盲区：] `abc` 与 Beal 等乘法刚性问题的反例天生携带高次素数幂因子 $p^m$（大 $m$），在张量 $T_m = op("diag")(1, p^m)$ 中模 $p^m$ 引发剧烈秩坍缩，从而冲破全局高度预算；相反，二元哥德巴赫中的素数 $p$ 与半素数 $q_1 q_2$ 均为无平方因子数（$v_p <= 1$），二者仅相差 Liouville 奇偶符号 $lambda = plus.minus 1$。Eto（2026）[73, 定理 II] 对正方形四顶点张量的分析恰好揭示了这一盲区的微观原型：将完全独立的系数矩阵 $C_1 = mat(1, 1; 1, 1)$（展平秩 $1$）与含单个负号耦合的矩阵 $C_(-1) = mat(-1, 1; 1, 1)$（展平秩 $2$，对应四量子比特簇态）置于正方形对角线上，因二者模 $2$ 同余，满足 ATG 几何公理的一切泛函（preflats/flats）对两者给出完全相同的价格 $4 ln 2$，无法分辨该 $-1$ 奇偶耦合。因此，若欲将张量定价几何推进至二元哥德巴赫猜想，核心挑战正在于构造能穿透小模同余表象、对无平方因子数双线性拆分敏感的新型张量构型或谱泛函。

= Lean 4 形式化验证审计 <app:lean>

#[
#set text(size: 9.7pt)
#set par(spacing: 0.45em, leading: 0.60em)
#set list(spacing: 0.22em)
开源仓库（#link("https://github.com/allenwoods/goldbach-conjecture")[https://github.com/allenwoods/goldbach-conjecture]）中的 `lean/` 目录为一个基于 Lean 4.37.1 与 Mathlib v4.37.1 的完整形式化项目。执行 `lake build`（共 4,263 个构建任务）通过，#strong[不含任何 `sorry`，不引入任何自定义公理]；`GoldbachEntropy/Check.lean` 打印审计的 47 条核心定理全部仅依赖 Lean 的三条标准基础公理：`propext`、`Classical.choice` 与 `Quot.sound`（其中 `baseEval_eq_iff` 仅需 `propext`）。熵公设在形式化中仅作为命题（`Prop`）类型的假设出现，从不被证明，忠实对应“先验公设”的认识论地位。

各模块形式化范围如下（完整定理名对照表见 `lean/README.md`）：
- #strong[`GoldbachEntropy/Basic.lean`：] 检查了核心不等式 `lower_bound_c`、`lower_bound_psi`、`ihat_ge_psi` 与 `no_contact`；数论实例定理 A（`theoremA`，定性存在性，正文利用逆函数 $x(hat(I))$ 给出的定量表示数下界未单独展开）；推论 A′ 与 A″（`goldbach_eventually`、`goldbach_of_effective`）；定理 B 第一步（`ratio_of_entropy`）、`R_mul_card` 与条件于引理 K 的 `theoremB`（结论表述为 $r^*(N)$，距 $r(N)$ 的 $0$ 或 $1$ 差值未展开）；以及命题 C 的单片 $chi^2$ 上界（`D2_le_chi2`，求和形式未单独展开）。
- #strong[`GoldbachEntropy/Slim.lean`（命题 E）：] 完整检查了单侧散度削弱 `ihatMinus_le_ihat`、`theoremA_slim1`、严格削弱见证 `witness_N10`（$hat(I)_1^(-) (10) = 0 < 1 < hat(I)_1 (10)$）、无条件正性 `K_N_one_pos`（$N >= 3$）、无分片定理 `theoremA_slim2`、$1 \/ 7$ 预算余量界 `unconditioned_headroom`、削弱链 `slim_hierarchy` 与约化表示的双向等价 `minimal_core_iff_goldbach`。
- #strong[`GoldbachEntropy/General.lean`（定理 A\* 与链式分解）：] 完整检查了有限空间两格合并数据处理不等式 `dBin_le_klDiv`、一般分片下界 `ihat_gen_ge_psi` 与渐近比值稳定性 `ratio_tendsto_one_gen`、任意 $k$ 分量构型上的定量下界 `theoremA_star_psi` 与存在性定理 `theoremA_star`，以及单片 $2 times 2$ 相对熵链式分解 `kl_chain_decomp_2x2`。
- #strong[`GoldbachEntropy/Decomp.lean`（命题 C′）：] 完整检查了初等（无微积分）有限离散分布 Pinsker 不等式 `pinsker_finset`、总量项与分布项精确分解 `ihat_eq_psi_add_J_add_U`、余项上界 `Uval_le_six_pinsker` 以及二元渐近充要条件 `ihat_tendsto_zero_iff`。
- #strong[`GoldbachEntropy/MultiOrbit.lean`（附录 I.1–I.5：多轨道双抵消、碰撞熵转移与三重表出）：] 完整检查了 14 条核心定理——反射相位无关性 `addPhase_mul_reflect`、CRT 单位群切片分解 `crt_unit_slice_sum`、实二次特征乘积无关性 `realChar_mul_reflect`、零均值对比双抵消 `multiOrbit_double_cancel` 与三项全抵消 `multiOrbit_triple_cancel`、理想均匀与经验边际参照桥接 `kl_ideal_empirical_bridge`、多轨道均匀参照 $chi^2$ 上界 `multiOrbit_J_sandwich`、模 5 双通道夹逼 `mod5_J_sandwich`、初等 Chebyshev 归纳的 $k$ 阶 Hölder–Rényi 转移界 `holder_renyi_transfer`、无进位 $b$ 进制唯一性 `baseEval_eq_iff` 与逐位相等 `noCarry_digit_sums_eq`、反射奇投影–Bhattacharyya 恒等式 `reflection_bhattacharyya_id`、素数坐标扩维相对熵 `primeCoord_expansion_kl` 以及邻域异常传播矛盾 `anomaly_propagation_contradiction`。
- #strong[`GoldbachEntropy/Grimm.lean`（附录 I.6：格林猜想解码熵夹逼、跨空间缺额转移与奇偶切换停机族）：] 完整检查了 7 条核心定理——标准自然数上的三项格林句 `grimm_three_consecutive`、条件解码熵无微积分双侧夹逼 `grimm_fiber_entropy_sandwich`、离散跳变阈值 `grimm_zero_deficiency_of_entropy_lt`、跨空间标签变换匹配损耗界 `deficiency_transfer_bound`、加乘度量无线性互控 `no_linear_bound_add_by_mul`、未停机全覆盖 `halting_sumset_all_even_of_none` 以及停机情形精确遗漏集 `halting_sumset_exact_missing`。

#strong[作为显式前提、未在 Lean 内证成的外部输入：] 引理 K（依赖 Siegel–Walfisz 定理 [79]，Mathlib 尚无）、附录 I.3–I.4 的解析主/次弧输入（Siegel 与 Siegel–Walfisz 定理 [79] 及 Vaughan 次弧指数和估计 [80]）以及 $4 times 10^(18)$ 以内的计算验证 [7]。

#strong[未形式化部分：] 命题 D（HL-AP $==>$ 熵公设）、命题 F（几乎所有偶数无条件熵渐近，依赖 Salmensuu 定理 1.4 [78] 与 Siegel–Walfisz 定理 [79]）、稀疏删除集合构造（附录 A.8）、$hat(I)_(w(N)) (N) < 1$ 的可判定性（附录 A.9）、附录 I 的解析积分步骤与数值表、Ramachandra–Shorey–Tijdeman 定理 [86] 与 Cook–Reckhow 形式系统 [87] 下的有限截断证明长度跨空间转换界（附录 I.6）。

#strong[与正文记号的细微差异：] Lean 中样本空间取 `0 ≤ n < N` 且 `gcd(N, n) = 1`（$N >= 2$ 时与正文一致）；正文中 $K = 0$ 时约定 $hat(I) = +infinity$，而 Lean 中除以 $0$ 返回 $0$，故相关公设与定理显式要求 $0 < K$；`Real.log 0 = 0` 与正文 $0 ln 0 = 0$ 约定完全一致。
]

= 数值表与可复现计算方法 <app:numerical>

#[
#set par(spacing: 0.42em, leading: 0.7em)
#show figure: set block(above: 0.4em, below: 0.4em)
#set list(spacing: 0.16em)
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.45em)
@tab:empirical-full 报告了分辨率 $w in \{1, 3, 5, 7, 11, 13\}$ 下四个代表性偶数的归一化剩余信息量 $hat(I)_w (N)$（由脚本 `paper/compute_info.py` 精确计算；若环境未安装 `numpy`，自动回退至纯 Python 标准库实现）。同时，实际与预测接触率之比 $R \/ K$ 在 $N = 10^6$ 与 $N = 10^7$ 处均从 $w = 1$ 时的约 $0.70$ 单调上升至 $w = 13$ 时的约 $0.98$。

#figure(
  caption: [四个偶数在分辨率 $w = 1$ 至 $13$ 下的归一化剩余信息量 $hat(I)_w (N)$（公设在 $w(N) = 4, W = 6$ 处取值与 $w = 3$ 列相同）。],
  booktabs-table(
    columns: (1.15fr, 0.9fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.9fr),
    align: (right, right, right, right, right, right, right, right),
    header: ([$N$], [$w = 1$], [$w = 3$], [$w = 5$], [$w = 7$], [$w = 11$], [$w = 13$], [$r^*(N)$]),
    [$1\,000\,000$], [$0.0738$], [$0.0044$], [$0.0044$], [$0.0021$], [$0.0092$], [$0.0935$], [$10\,804$],
    [$1\,000\,002$], [$0.0111$], [$0.0111$], [$0.0030$], [$0.0012$], [$0.0070$], [$0.0931$], [$16\,400$],
    [$10\,000\,000$], [$0.0683$], [$0.0036$], [$0.0036$], [$0.0014$], [$0.0018$], [$0.0124$], [$77\,614$],
    [$30\,030\,000$], [$0.00043$], [$0.00043$], [$0.00043$], [$0.00045$], [$0.00079$], [$0.0050$], [$588\,532$],
  ),
) <tab:empirical-full>

该表清晰展示了典型的偏差–方差权衡：随 $w$ 初步增大，局部余数结构被逐步剥离，$hat(I)_w (N)$ 迅速下降（$N = 30\,030\,000 = 2 dot 3 dot 5 dot 7 dot 11 dot 13 dot 10^3$ 事先剔除了全部小素数死区，故起始值即极小）；然当 $w$ 过大导致分片数接近接触点总数 $r^*(N)$ 时，有限样本涨落使剩余信息量显著反弹。启发式估计为
$ hat(I)_w (N) approx ((1 - rho_w)^2) / (2 (1 - macron(p))^2) + ("有接触可能的片数") / (2 r^*(N)), $
其中 $rho_w = product_(p > w, p divides.not N) (1 - (p - 1)^(-2))$，$macron(p)$ 为片内典型素数密度。例如 $N = 10^7, w = 13$ 时，有接触可能的片数为 $1\,980$，第二项为 $1\,980 \/ (2 times 77\,614) approx 0.0128$，第一项约 $0.0005$，合计与实测值 $0.0124$ 高度吻合。

按命题 C′ 的精确分解 $hat(I)_w (N) = psi(s) + J_w (N) + U_w (N)$，@tab:decomp-w6 拆解了主表四个偶数在 $W = 6$（$w = 3$）处的总量项、分布项与余项。由于当 $3 divides N$ 时反射将模 $6$ 的 $1, 5$ 两类互换，强制实际与预测配对严格平分（$J_6 = 0$）；而当 $3 divides.not N$ 时满足 $gcd(t(N - t), 6) = 1$ 的好片仅有一条，其余分片仅在加数为 $3$ 时才可能配对，故 $W = 6$ 尚不足以检验多条可行反射轨道之间的分配。

#block(breakable: false)[
#figure(
  caption: [四个代表性偶数在 $W = 6$（$w = 3$）处的命题 C′ 精确分解（各列独立四舍五入）。],
  booktabs-table(
    columns: (1.15fr, 0.95fr, 0.95fr, 0.9fr, 0.95fr, 0.8fr),
    align: (right, right, right, right, right, right),
    header: ([$N$], [$hat(I)_6$], [$psi(s)$], [$J_6$], [$U_6$], [$J_6 \/ hat(I)_6$]),
    [$1\,000\,000$], [$0.004418$], [$0.002204$], [$0.000048$], [$0.002166$], [$1.08%$],
    [$1\,000\,002$], [$0.011090$], [$0.006612$], [$0.000000$], [$0.004478$], [$0.00%$],
    [$10\,000\,000$], [$0.003596$], [$0.002047$], [$0.000006$], [$0.001543$], [$0.16%$],
    [$30\,030\,000$], [$0.000425$], [$0.000196$], [$0.000000$], [$0.000229$], [$0.00%$],
  ),
) <tab:decomp-w6>
]

为分离多轨道分配偏差与细分造成的有限样本稀疏效应，@tab:decomp-moduli 固定 $N = 10^6$、将模数提高至 $W = 30\,030$，并与保持各分片单侧边际 $(m_t, l_t, r_t)$ 及反射对称性 $c_(t') = c_t$ 的精确随机置换零模型（200 次独立抽样，`seed = 42`）对照。随 $W$ 增大，总量项 $psi(s)$ 从 $0.002204$ 单调降至 $0.000190$；实测分布项 $J_w$ 在 $W = 2\,310$ 与 $30\,030$ 处分别达 $0.003314$ 与 $0.033598$，均落在零模型期望值 $0.2$ 个标准差以内。这定量证实了大模数处 $J_w$ 的反弹完全来自样本稀疏涨落，未观察到超出局部独立模型的跨轨道偏置。

#block(breakable: false)[
#figure(
  caption: [$N = 10^6$ 变模数分解与反射对称固定边际随机置换基线校准（200 次抽样，`seed = 42`）。],
  booktabs-table(
    columns: (0.75fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.72fr, 1.55fr),
    align: (right, right, right, right, right, right, right),
    header: ([$W$], [$hat(I)_w$], [$psi(s)$], [$J_w$], [$U_w$], [$J_w \/ hat(I)_w$], [$bb(E)_("null")[J_w] plus.minus "SD"$]),
    [$6$], [$0.004418$], [$0.002204$], [$0.000048$], [$0.002166$], [$1.08%$], [$0.000064 plus.minus 0.000018$],
    [$210$], [$0.002123$], [$0.000794$], [$0.000160$], [$0.001169$], [$7.54%$], [$0.000407 plus.minus 0.000162$],
    [$2\,310$], [$0.009150$], [$0.000374$], [$0.003314$], [$0.005463$], [$36.21%$], [$0.003235 plus.minus 0.000439$],
    [$30\,030$], [$0.093538$], [$0.000190$], [$0.033598$], [$0.059750$], [$35.92%$], [$0.033894 plus.minus 0.001646$],
  ),
) <tab:decomp-moduli>
]

#strong[复现指令：]
#v(0.25em)
#[
#set text(size: 8.7pt)
#set par(leading: 0.62em, spacing: 0.35em)
#set list(spacing: 0.28em)
- 计算 @tab:empirical-full：`python3 paper/compute_info.py 1000000 1000002 10000000 30030000`
- 计算命题 C′ 分解与多模数随机置换基线校准：`python3 paper/compute_info.py --diagnose`
- 计算 @tab:ulam（Ulam 螺旋二次多项式检验，纯 Python 标准库）：`python3 paper/ulam_check.py`
- 核查第 6.3 节三变量反例（精确有理数与高精度自然对数）：`python3 paper/check_kl_converse.py`
- 核查附录 I 多轨道双抵消、三重表出与二次稀疏族数值检验（纯 Python 标准库）：`python3 paper/check_multiorbit.py`
- 核查附录 I.6 格林猜想、条件解码熵与奇偶切换停机族（纯 Python 标准库）：`python3 discussions/2026-12-27-grimm-proof-complexity/check.py`
- 重新生成图 1–8：`python3 paper/figures/make_figures.py`
- 编译本文 PDF（需 Noto Serif/Sans CJK SC 字体）：`typst compile paper/extremely-stupid-proof.typ`
]
]

= 方法说明与多模型协作记录 <app:collab>

本文由作者林懿伦与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini，以及用于移动端讨论的豆包［Doubao］手机 App）借助协同工具 #link("https://github.com/Hyprial/mobe/")[mobe] 等协作完成。完整原始讨论记录保存于项目 GitHub 仓库（#link("https://github.com/allenwoods/goldbach-conjecture")[https://github.com/allenwoods/goldbach-conjecture]）的 `discussions/` 目录：
- #strong[前期讨论（part 1）：] 作者提出的初始核心视角——尝试超越“数”的表象而从空间与对称出发重述问题、以平移和伸缩区分加法与乘法、探究广义素数结构与闭合桥。
- #strong[后续收敛讨论（part 2 与总结文档）：] 与多个模型共同将上述直觉推进至阿代尔视角、局部–整体原理、奇偶障碍、接触面与条件互信息、余数通道与反相关错位模型、GRH 与纯筛法界限、公设三步极小化与四维放宽坐标系。
- #strong[专题研究稿归档（PR #6、#7、#8、#10，已并入 `main`）：] 仓库同步保存了围绕剩余熵几何的四份独立专题稿——`paper/entropy-correlation-targets.md`（五项可证伪算术相关性目标）、`paper/mod5-entropy/`（模 5 双通道抵消与牛顿幂和极稀疏族）、`discussions/2026-12-27-generation-geometry-information/`（生成几何、奇投影–Bhattacharyya 恒等式、素数平方邻域与异常传播边界）及 `discussions/2026-12-27-grimm-proof-complexity/`（格林猜想、解码熵夹逼、奇偶切换停机族与证明复杂度传递），其核心结论与 Lean 4 形式化证明均已提炼整合至附录 I。
- #strong[作者贡献与模型分工：] 空间思考框架、以收敛刻画整数、“数是一种幻觉”与“可数性投影”的哲学母题、整数熵公设及其与平行公设的类比、论文标题与研究定位来自作者；将直觉形式化为精确数学定义、完成并审校定理 A/A\*/B 与命题 C/D/E 的证明及反例边界、编写数值脚本与 SVG 示意图、检索核实文献、执行 Lean 4 形式化证明及论文排版由各模型协作完成。

文中标为已发表定理的引用均经过检索核实作者、标题、年份、出处与页码。正文中引用的近期预印本（[38]–[40]、[43]、[44]、[72]–[74]）均已对照 arXiv 或 GitHub 原文核实并明确标示预印本身份；讨论记录 part 1 中提及的其余未核实预印本均未采用。

= 面向非数学专业读者的通俗导读与核心概念释义 <app:tldr>

#remark(title: "阅读提示")[
  本附录面向非数学专业、跨领域或初次接触解析数论的读者撰写，不引入新的形式命题，亦不替代正文与附录 A–B 中的严格证明。读者可先通读本附录建立整体“形”的图像，再按兴趣回到正文或附录 D（Lean 4 审计）查阅严谨的“数”。
]

== 全文通俗导读（TL;DR）：我们究竟做了什么，又为什么要这样做

#strong[一句话定位。] #strong[本文没有无条件证明哥德巴赫猜想。] 我们所做的，是提出一条显式的“局部–整体剩余熵公设”，构建简称为#strong[剩余熵几何]（#emph[Residual Entropy Geometry]）的信息几何分析框架，用机器可验证的形式化证明阐明它如何推出充分大偶数的哥德巴赫表示，再把单侧判据精确地改写为两个不同素数的配对问题；更重要的是，我们以它为原点，把过去百年间高度专业化的数论名作重新排列在同一张#strong[可视化的放宽坐标系]上。

#strong[核心目标与“数形结合”的人机协同。] 本文希望贡献的核心价值，在于提供一个#strong[新的思考维度]——这恰恰是当前 AI 最不擅长自发提出的东西。模型擅长在既有专业框架内演算，却很难自己跳出常规定义去重新选定观察坐标；而一旦选定了合适的新坐标，散落于各篇艰深论文中的定理便能互相照亮，露出彼此共享的边界、新问题与新思路。正如华罗庚先生所说：“#strong[数缺形时少直觉，形少数时难入微。]”[66] 在过去，一名研究者往往必须同时掌握这两种思维；初学者更是经常需要等待前辈向他展示概念背后的“形”，才能真正跨过抽象符号的门槛——就像《爱与数学》[67] 中，数学家叶夫根尼·彼得罗夫（Evgeny Evgenievich Petrov）在科洛姆纳抛开枯燥公理，用正方形桌面的对称性与夸克“八重道”图形（“形”）让十六岁的爱德华·弗伦克尔（Edward Frenkel）瞬间读懂抽象的对称群 $upright("SU")(3)$。今天，AI 第一次得以在#strong[两个方向上同时]辅助研究者：一边借助 Lean 4 形式化证明与数值脚本把“数”推向滴水不漏的“入微”精度，一边借助空间图景与统一坐标系把“形”直观地呈现出来，帮助跨领域研究者进入陌生领域，并将可能有价值的观点以符合学术规范的方式表达出来。

#strong[五步读懂全文逻辑主线：]

1. #strong[为什么哥德巴赫猜想这么难？（第 1–2 节：加乘“双声道”冲突）]
   单独只看加法（比如平移 $n mapsto n + h$），整数非常规整；单独只看乘法（比如分解素因数），结构也很清晰。但“素数”由乘法定义，“两个数相加等于偶数 $N$”由加法定义。把区间 $(1, N - 1)$ 沿中点 $N \/ 2$ 像照镜子一样对折，让 $n$ 和 $N - n$ 配成一对搭档，哥德巴赫猜想问的就是：#emph[对每个大于 $2$ 的偶数 $N$，是否至少有一对镜面搭档，左右两边恰好都是素数？]

2. #strong[什么是“剩余熵公设”？（第 3 节：扣掉明面规则后，镜子两边不暗中串通）]
   有些配对失败完全是“明面规则”导致的——比如偶数不能当大素数；若 $3$ 不整除 $N$，则 $n$ 和 $N - n$ 中不能有任何一个是 $3$ 的倍数。把所有小素数（$p <= w(N)$）的余数过滤规则全部算清、扣干净之后，本文提出的熵公设 $E$ 用日常语言说只有一句话：#emph[左边是不是素数，和它镜面对面的搭档是不是素数，在渐近意义下不再残留任何暗中串通的统计信息（归一化条件互信息趋于 $0$）。] 需要特别注意：这是施加于整数集的一条单向先验公设，而非声称“剩余信息为 $0$ 就是整数的唯一定义”。

3. #strong[为什么自嘲“极其愚蠢”，又如何把公设“瘦身”到底？（第 4 节：定理 A–E）]
   之所以叫“极其愚蠢的条件证明”，是因为一旦承认这条公设，推出哥德巴赫猜想几乎不需要任何高深技巧：假设某个大偶数 $N$ 连一对“素数+素数”搭档都没有，那就意味着“只要左边是素数，右边必不是素数”——镜子两边必须达成极端默契的回避。信息论硬算表明，这种完美回避至少要消耗整整 $1$ 个单位的归一化信息量；而公设要求它趋近于 $0$（远小于 $1$），立刻产生矛盾！命题 E 保留了“两个不同素数”的限制。若只要求两个素数相加，还要允许 $N=2p$ 时的 $p+p$。

4. #strong[百年数论名作如何在同一张地图上重排？（第 5 节：四维放宽坐标系与三堵反例墙）]
   既然原点（逐点、不平均、精确区分素数的零剩余信息）至今无人能直接证明，过去百年的大师们实际上是在沿着四个坐标轴分别“退让一步”：① #strong[增加平均自由度]（例如对许多偶数取平均，或像三素数定理那样多加一个素数作缓冲）；② #strong[放宽奇偶容忍度]（例如陈景润 `1+2` 允许右边是“素数或两个素数的乘积”，绕开筛法分不清奇数个还是偶数个素因数的障碍）；③ #strong[加强解析输入]（如广义黎曼猜想 GRH，但文中阐明即便 `GRH + 任何纯筛法` 依然翻不过奇偶墙）；④ #strong[切换到带额外几何对称性的空间]（如有限域多项式环 $FF_q [t]$）。附录 B 构造的三个反例则像三面护栏，说明少了哪一项放宽就会撞墙。

5. #strong[一棵公设之树与一个逻辑陷阱（第 6 节：定理 A\* 与 $Pi_1$ 陷阱）]
   把“镜面对折 $n <-> N - n$”换成“平移 $n <-> n + 2$”或二次多项式模板，仍然可以使用定理 A\*。但每个构型都有自己的熵公设，还要检验预测计数的增长。例如，若只知道每个充分长的前缀中都有一对孪生素数，可能反复数到的是同一对。同时文末提醒读者避开一个常见的类比误区：不能把哥德巴赫像欧氏几何平行公设那样理解为“万一不可证就当公设”——因为它是 $Pi_1$ 陈述，一旦在算术公理里不可证伪（包含不可判定），它在标准自然数上就已经自动为真了。

== 核心数学专业概念的科普释义

以下四组解释将正文中频繁出现的专业术语拆解为“直观比喻”与“在本文中的作用”，便于跨领域读者随时查照。

=== 第一组：空间、对称与余数过滤

- #strong[覆盖塔、射影极限 $hat(ZZ)$ 与螺线管 $cal(S)$（阿代尔环 $AA_QQ$）：] 想象把模 $2$、模 $6$、模 $30$……的周期圆环一层层叠成无限精密的齿轮塔，每往上一层刻度更细。这串无穷嵌套圆环的极限称为螺线管 $cal(S)$：顺着圆环切线走代表连续的“大小”（阿基米德方向），沿着竖直横截面看则是同时记录所有素数余数的指纹 $hat(ZZ)$（非阿基米德方向）。它为本文提供了“把局部余数规则与全局密度放进同一幅图”的几何舞台。
- #strong[反射对合 $sigma_N$ 与约化样本空间 $Omega_N$：] $sigma_N (n) = N - n$ 就是把区间 $(1, N - 1)$ 沿中点对折照镜子（做两次回到原点，称为“对合”）。$Omega_N$ 是先把与 $N$ 有公因数的天然“死区”（例如偶数位，以及当 $3 divides N$ 时所有 $3$ 的倍数位）剔除后留下的有效候选池，其大小由欧拉函数 $phi(N)$ 给出。
- #strong[局部–整体原理与奇异级数 $frak(S)(N)$：] 先逐个检查每个小素数 $p$ 的余数关卡分别放行了多少比例的候选搭档，再把所有素数关卡的修正因子连乘起来，得到的总体修正系数就是奇异级数 $frak(S)(N)$。例如当偶数 $N$ 含因子 $3$ 时，模 $3$ 的关卡只需排除 $3$ 的倍数本身而非两个余数类，因此这类偶数的 $frak(S)(N)$ 反而更大、素数对更密。

=== 第二组：信息论与偏差标尺

- #strong[相对熵（KL 散度 $D(P || Q)$）与条件互信息 $I(xi; eta | tau)$：] KL 散度用来度量“真实概率分布 $P$ 偏离基准猜测 $Q$ 有多远”——完全一致时为 $0$，偏差越离谱数值越大（但绝不为负）。条件互信息 $I(xi; eta | tau)$ 则度量“在已经知道模 $W$ 的余数标签 $tau$ 之后，左边是不是素数（$xi$）还能额外泄露多少关于右边是不是素数（$eta$）的秘密”。
- #strong[数据处理不等式（DPI）与接触亏损函数 $psi(x)$：] DPI 是一条极其朴素的信息铁律：把细分类账本合并成粗分类账本（只看“是不是双素数”这一格，把其余三格混在一起），信息量只会减少不会无中生有。合并后的最小信息代价恰好是碗形凸函数 $psi(x) = x ln x - x + 1$（这里 $x = R \/ K_w$ 是真实素数对数与独立预测数之比）：预测完全准确（$x = 1$）时落在谷底 $psi(1) = 0$；一对都没有（$x = 0$）时代价高达 $psi(0) = 1$。
- #strong[单侧接触亏损散度 $hat(I)_w^-$：] 普通互信息像一根双向弹簧——素数对“比预期少”和“比预期多”都会被罚分；命题 E 中定义的单侧散度 $hat(I)_w^-$ 只在素数对#emph[少于]预期（$R < K_w$）时计罚分，专抓“逃避接触”，从而精准剥离掉证明存在性时用不着的多余约束。
- #strong[卡方（$chi^2$）夹逼与 Pinsker 不等式（命题 C）：] 对数形式的 KL 散度有时不便直接用数论方法估算；卡方散度（平方误差）提供它的上界，Pinsker 不等式（绝对概率差）提供它的下界，相当于给信息量配了两把更好操作的卡尺。

=== 第三组：筛法、奇偶墙与解析数论工具

- #strong[Liouville 奇偶函数 $lambda(n)$ 与 Selberg 奇偶障碍（拉链错位）：] 把一个数含奇数个素因数（如素数、三素数乘积）标记为 $-1$，含偶数个素因数（如两个素数的乘积 $p_1 p_2$）标记为 $+1$。传统筛法只统计“不被小素数整除”的余数频率，天生分辨不出留下的数是 $-1$ 还是 $+1$；因此在不破坏任何小素数余数统计的前提下，可以构造出一种“拉链错位”的虚拟世界——把素数和半素数在镜子两边错齿排列，令所有“素数+素数”搭档全部落空。这就是纯筛法撞上的奇偶障碍。
- #strong[圆法（Circle Method）与 Parseval 能量预算：] 圆法把“数有多少对素数相加等于 $N$”翻译成傅里叶声波的共振积分：小分母有理数附近的低频主旋律叫“主弧”，其余高频杂波叫“余弧”。二元哥德巴赫只乘了两条声波，能量预算（Parseval 恒等式）刚好卡在临界线上压不住杂波；三素数定理（$p_1 + p_2 + p_3 = N$）多乘了第三条声波，立刻腾出足够的衰减余量压平杂波。
- #strong[Siegel–Walfisz 定理、Bombieri–Vinogradov 定理与广义黎曼猜想（GRH）：] 这三者衡量的都是同一件事：“素数在不同余数跑道（等差数列）里分布得有多均匀”。Siegel–Walfisz 只保证模数增长极慢的少量跑道（已无条件证明）；GRH 假设所有狄利克雷 $L$ 函数的非平凡零点都落在直线 $op("Re")(s) = 1\/2$ 上，保证单条大模跑道仍有平方根级精度；Bombieri–Vinogradov 则是#emph[无条件]证明了“把模 $q <= X^(1\/2 - epsilon)$ 的所有跑道误差平均起来看，效果与 GRH 相当”（常被称为“平均意义下的 GRH”）。但三者约束的都是单边线性跑道，单靠它们加上纯筛法仍打不破双边配对的奇偶墙。
- #strong[函数域 $FF_q [t]$ 与 Frobenius 自同态：] 把“整数”换成“有限域上的多项式”，把“素数”换成“不可约多项式”，数论中的许多问题都有一对镜像兄弟。多项式世界比整数世界多出一根神奇的几何旋钮——Frobenius 映射（$x mapsto x^q$），让数学家得以借助代数几何工具攻克整数上卡住的难关，在奇特征且 $q$ 足够大的情形下真正证出了多项式版哥德巴赫与孪生素数定理。

=== 第四组：数理逻辑与机器形式化验证

- #strong[Presburger 算术、Skolem 算术与皮亚诺算术（PA）：] 只允许做加法的自然数逻辑（Presburger）和只允许做乘法的自然数逻辑（Skolem）都很温顺，任何命题的真假都能由算法判定；一旦把加法和乘法同时放进同一个公理系统（皮亚诺算术 PA），哥德尔不完备定理立即生效，出现系统内部既不能证真也不能证伪的命题。
- #strong[算术量词层级（$Pi_1, Sigma_2, Pi_3$）与“$Pi_1$ 独立性陷阱”：] 按“对所有（$forall$）”和“存在（$exists$）”交替的层数给命题分级。哥德巴赫猜想形如“对所有偶数 $N > 2$，在有限范围 $(1, N)$ 内能查到一对素数之和为 $N$”，内层检查有限步必停，外层只有一层 $forall$，属于最底层的 $Pi_1$ 命题。若它为假，就一定存在某个具体的反例偶数 $N_0$，计算机有限步就能算出来并证伪；反过来说，#emph[一旦它无法在 PA 中被证伪（含不可判定情形），就意味着现实世界里不存在任何反例偶数，它在标准自然数上已经自动为真]。本文的熵公设包含极限（“对任意精度 $epsilon$，存在阈值 $N_0$，对所有 $N >= N_0$……”），属于更高层的 $Pi_3$ 命题，因此不掉入这个短路陷阱。
- #strong[非标准模型与平行公设类比的边界：] 为什么欧氏几何的平行公设可以分叉出双曲几何，而 $Pi_1$ 算术命题不能简单照搬？因为一阶逻辑下的 PA 除了我们熟悉的普通自然数 $0, 1, 2, dots$（标准模型）外，还存在带有“无穷大幽灵整数”的非标准模型；不可判定的 $Pi_1$ 命题只能在幽灵整数上失效，在普通自然数上依然成立。
- #strong[Lean 4 形式化验证（无 `sorry`、无自定义公理）：] Lean 4 是一种交互式定理证明软件，相当于绝不放过任何跳步、笔误或偷换前提的“终极逻辑裁判”。“无 `sorry`”表示全部证明步骤均已完整写出、没有用占位符跳过；“无自定义公理”表示没有往系统里暗塞任何未经证明的数论假设——待探讨的熵公设全部明明白白地写在定理的“如果（前提）”一栏中，任何人都可以在本地一键复核。

= 将加乘独立或哥德巴赫猜想证为相对独立公设的元数学路线图 <app:roadmap>

#remark(title: "性质与边界说明")[
  本附录梳理将“加乘剩余独立”或二元哥德巴赫猜想相对于给定形式公理体系证为独立公设的元数学路线图，并进一步从广义步进、无穷维素数坐标空间与“零密度例外集对空集”的视角厘清定理、假命题与相对独立公设之间的精确边界。本附录作为第 @sec:general 节算术量词层级分析的方法论延伸，不宣称已完成其中任何独立性证明。
]

== 核心问题与模型论独立性的三步路线

记 $G$ 表示每个大于 $2$ 的偶数都是两个素数之和，$G_("ev")$ 表示充分大的偶数均有表示，$E$ 表示第 @sec:entropy 节的渐近熵公设。三者的否定具有不同的量词结构。

在一阶逻辑中，由完备性定理，句子 $P$ 独立于理论 $T$ 当且仅当 $T+P$ 与 $T+not P$ 分别有模型。正反两侧须针对同一句子，不能在中途更换目标。

1. #strong[明确基础公理底座 $T$：] “公设”与“独立性”永远是相对于给定公理体系而言的。对自然数算术，基础底座 $T$ 由弱到强通常分为三档：
   - #emph[弱算术公理系统]：例如仅含基本有序环法则与无量词（开放公式）归纳的 `IOpen`，或有界公式归纳的 $I Delta_0$（不含高阶解析工具）；
   - #emph[一阶皮亚诺算术 `PA`]：标准自然数的一阶递归公理化；
   - #emph[集合论总底座 `ZFC`]：现代数学的常规形式化基础。

2. #strong[按目标选择反例模型.] 固定 $T$ 与 $P$，若能构造满足 $T$ 和 $not P$ 的模型，就得到 $T$ 不能证明 $P$。对三个目标，反例模型的要求分别如下。
   - 对 $G$，一个大于 $2$ 且没有两素数表示的偶数 $N^*$ 即可。
   - 对 $G_("ev")$，每个内部界之外都须有反例。即便 $N^*$ 是非标准数，模型内仍有比它大的数，故单一反例并不足够。
   - 对 $E$，先固定熵比较的算术编码（见附录 A.9），再要求模型内部满足
     $ exists epsilon in QQ_(>0), quad forall B, quad exists N >= B, quad 2 divides N and N>=4 and hat(I)_(w(N))(N) >= epsilon. $

3. #strong[区分不可证与独立.] 若 $T$ 包含 Robinson 算术 $Q$，任何标准有限的哥德巴赫反例都能在 $T$ 中核验。因此若 $T+G$ 有模型，$G$ 就在标准自然数中为真。若此时还存在 $T+not G$ 的模型，其中的反例必为非标准数。仅构造后一种模型既不能排除标准反例，也不能推出独立性。渐近公设 $E$ 没有上述有限反例论证。

== 推进独立性或重构公理底座的三条现实切口


1. #strong[切口一：开放归纳的不可证方向.] Shepherdson [68] 构造的开放归纳模型只有标准的正不可约元 [77, 引言与注 3.7]。在其非负部分中以大于 $1$ 的不可约元定义素数。取任一正的非标准整数 $H$，则 $2H$ 不可能是两个素数之和，因为两个标准整数之和仍是标准整数。对任一内部界 $B$ 可取 $2(H+B)$，故反例无界。这说明 `IOpen` 既不能证明 $G$，也不能证明 $G_("ev")$。这个模型中素数本身有界，尚未实现保留良好素数边际的错位构型。该结论不直接推广到 $I Delta_0$ 或 `PA`，也没有给出 $G$ 的独立性。
2. #strong[切口二：以渐近熵公设 $E$ 为独立性靶标.] Paris 与 Harrington [69] 的加强版有限 Ramsey 定理给出了独立于 `PA` 的组合命题。对本文的 $E$，首先须在所选理论中明确有限分布、对数逼近与比较的编码。随后可研究在保持给定边际估计时，能否使归一化信息量在模型内部无界多个偶数上偏离零。量词复杂度本身不能决定独立性。
3. #strong[切口三：跳出以 $+1$ 为主角的扁平公理，考察新的几何或跨尺度假设.] 后记与附录 C.1 提及阿代尔空间 [19, 65]、双曲仿射群 $a x + b$ [62, 63] 与一元域 $FF_1$ 纲领 [21, 22]（包括附录 C.8 评述的基于 Strassen 渐近谱与阿代尔定价的算术张量几何前沿探索 [71–73]）。若据此提出附加假设，或借鉴 Tao [12] 的熵递减方法沿覆盖塔分辨率步进建立跨尺度条件熵耗散假设，仍须说明假设在给定算术理论中的表述，以及它如何约束镜像配对。（关于广义步进如何统摄函数空间模型及无穷维素数坐标图景的展开见下文 @sec:prime-coord 节。）

== 广义步进、无穷维素数坐标图景与“补空洞锁相” <sec:prime-coord>

#strong[多维广义步进统摄函数空间，以及累计素数自信息与双边相位.] 将一维的横向步进 $n mapsto n + 1$ 扩展为同时横跨水平位置、纵向覆盖塔分辨率 $w$（及更高局部坐标）的多维广义步进后，广义算术对象沿纵向尺度轴展开的跨尺度投影轨迹 $w mapsto f(w)$ 天然构成函数空间中的一个截面。因此，“以广义步进取代 $+1$ 作为第一性操作”在几何上自然统摄了非标准模型中的函数空间构造路线：普通整数只是这些截面在单一分辨率上的投影点，而函数本身则可视作信息熵沿尺度轴变化的离散或分片表达。另一方面，若为每个素数 $P_k$ 赋予其对数自信息权重 $w_k = ln P_k$，其累计和恰好给出 Chebyshev 第一函数
$ theta.alt(x) = sum_(p <= x) ln p tilde x $
（与素数定理等价）。这说明单侧累计的素数自信息在宏观上能够重新恢复 $NN$ 的线性 $+1$ 尺度；但单侧粗粒化熵增 $Delta H$ 会丢失位置相位信息——正如附录 B.3 的拉链错位重排所示，它可以在严格保持单侧素数密度与全部小模边际的同时彻底抹消接触数——因此，单侧熵步进必须与衡量跨镜面相位的双边条件互信息 $hat(I)_w (N)$ 配对使用。

#strong[无穷维正交素数坐标空间与“补空洞零自由度锁相”.] 依据算术基本定理与 Harald Bohr 的无穷多变量对应思想 [75]，每个正整数 $n = product_(k >= 1) P_k^(e_k)$ 均可唯一地双射到无穷维非负整数格点向量 $bold(e) = (e_1, e_2, dots) in NN^(plus.o infinity)$：单位元 $1$ 位于原点 $bold(0)$（第 $0$ 层），素数 $P_1 = 2, P_2 = 3, P_3 = 5, dots$ 是互相正交的单位基向量（构成 $ell^1$ 第 $1$ 球面 $norm(bold(e))_1 = Omega(n) = 1$），半素数 $p q$ 构成第 $2$ 球面（$norm(bold(e))_1 = 2$），Liouville 奇偶函数 $lambda(n) = (-1)^(norm(bold(e))_1)$ 恰好是该无穷维格点上的黑白棋盘着色，而对数高度 $H(bold(e)) = sum_(k >= 1) e_k ln P_k = ln n$ 是一个线性泛函。由此须纠正一个常见直觉上的因果倒置：素数间隙 $(P_(k - 1), P_k)$ 内的合数并非事后对 $P_k - P_(k - 1)$ 的切分，而是由#emph[此前] $k - 1$ 根素数坐标轴生成的格点在一维对数投影 $exp(H(bold(e)))$ 下事先铺满的位置；反过来，每一根新素数坐标轴的权重 $w_k = ln P_k$ 都由 $+1$ 格点上首个未被覆盖的空洞#strong[零自由度锁相]生成。作为对照，Beurling 广义素数系统 [76] 允许自由指定坐标轴权重 $tilde(w)_k$，虽仍保留唯一分解与宏观密度 $N(x) tilde c x$，却丧失了 $+1$ 补空洞锁相刚性，因而可能破坏奇偶平衡乃至制造反相关。在此空间中，二元哥德巴赫猜想可几何地改写为：在补空洞锁相权重向量 $bold(w) = (ln 2, ln 3, ln 5, dots)$ 下，对每个偶数 $N >= 4$，指数对折超曲面
$ cal(S)_N : quad exp(bold(e) dot bold(w)) + exp(bold(f) dot bold(w)) = N $
必定至少命中第 $1$ 球面上的一对单位基向量（即 $norm(bold(e))_1 = norm(bold(f))_1 = 1$）。

#strong[“不发生集体闪避反相共振”落回自然数空间的两种具体表现.] 将上述无穷维几何条件投影回标准自然数轴 $NN$，它恰好对应两种彼此等价的具体现象：
1. #emph[空间位置表现（以 $0$ 为锚点的筛网拒绝围绕 $N\/2$ 全局拉链错齿）]：$NN$ 上的素数与半素数是由以原点 $0$ 为锚点、周期分别为 $2, 3, 5, dots$ 的埃拉托斯特尼筛法定位的，与远处任意指定的中点 $N\/2$ 并无预设相位锁定。所谓“集体闪避”，就是存在某个充分大偶数 $N$，使得 $(1, N\/2)$ 内约 $N \/ (2 ln N)$ 个素数经 $N\/2$ 镜面对折后，百分之百无一例外地落在合数 $N - p$（尤其是与素数共享全部小模同余影子的第 $2$ 球面半素数）之上，围绕 $N\/2$ 拼成一条零缺陷的拉链错齿构型。
2. #emph[频域波动表现（傅里叶余弧杂波拒绝在 $N$ 处相干反相抵消主项）]：在圆法积分 $sum_(p + q = N) (ln p)(ln q) = integral_0^1 S(alpha)^2 e^(-2 pi i N alpha) dif alpha$ 中，小分母有理数附近的主弧给出预测主项 $frak(S)(N) N$（对应无权计数约 $frak(S)(N) N \/ (ln N)^2$），其补集余弧亦包含大分母有理数。若某偶数处加权计数归零，精确恒等式是余弧积分等于主弧积分之相反数；将主弧积分替换为预测主项 $frak(S)(N) N$ 时，须同时保留主弧近似误差。所谓“集体闪避反相共振”，即指余弧（含该近似误差）在相位 $e^(-2 pi i N alpha)$ 处发生精密相干抵消，将正主项精确压零。

== 零密度例外集与空集之隔：定理、假命题与独立公设的三分判据 <sec:trichotomy>

#strong[无条件“零密度例外集”定理与启发式“零概率”的逻辑缺口.] 记哥德巴赫例外偶数集为 $cal(E) = \{N >= 4 : 2 divides N, r(N) = 0\}$。Chudakov、van der Corput 与 Estermann（1937–1938）[29–31] 以及 Montgomery 与 Vaughan（1975）[6] 依托 Parseval 的 $L^2$ 总能量预算，已无条件证明存在常数 $delta > 0$ 使 $|cal(E) inter [1, X]| = O(X^(1 - delta))$，从而例外偶数的渐近密度严格为零：$lim_(X -> infinity) |cal(E) inter [1, X]| \/ (X \/ 2) = 0$（本文命题 F 进一步基于 Salmensuu 定理 [78] 无条件证明，除密度为零的例外集外，完整归一化剩余熵本身亦满足 $hat(I)_(w(N)) (N) -> 0$）。与此同时，在 Cramér–Granville 局部修正随机模型 [23] 下，单个大偶数 $N$ 所有容许余数轨道同时落空的启发式概率约为 $exp(-frak(S)(N) N \/ (2 (ln N)^2))$；结合 $4 times 10^(18)$ 以内的数值验证 [7]，对其余全部偶数求和仍远低于 $10^(-4 times 10^(14))$。然而，对于确定性的离散序列而言，#strong[渐近密度为零（测度为零）并不蕴含集合为空（$cal(E) = emptyset$）]——正如完全平方数或 $2$ 的幂集密度同样为零却含有无穷多个元素。由于缺乏逐点 $L^infinity$ 估计，全局 $L^2$ 能量上限在逻辑上仍留有一条零测度漏洞：余弧杂波能量可能像针状脉冲一样高度聚焦于某个极稀疏的无穷偶数子序列上，附录 A.8 与 B.1 构造的稀疏删除集合正是这一漏洞的人工见证。

#strong[从“零密度”坍缩到“空集”的保结构刚性条件.] 能否把问题归结为“找到一个与自然数集一一映射的集合，使其中上述零概率事件等于空集”？必须强调，仅保持可数基数 $aleph_0$ 的集合论双射 $Phi : NN -> X$ 远不足以完成证明，因为裸双射会彻底抹除加法对折与素因数分解结构。要将零密度例外集真正压坍为 $cal(E) = emptyset$，所需的是一种#strong[保结构（同时忠实传递加法与乘法）的几何嵌入]，使目标空间具备某种#emph[抗尖峰刚性]——例如紧性、谱隙，或某种单调正曲率／能量惩罚机制，迫使任何单点处的完全反相抵消都必须付出无穷大能量代价。

#strong[例外集判据的三分表：严辨“假命题”与“相对独立公设”.] 最后必须纠正一种常见混淆：在标准自然数上证明 $cal(E)(NN) != emptyset$ 绝#emph[不]意味着哥德巴赫猜想是一条公设。只要存在一个标准有限反例 $N_0 in NN$，有限计算便能在 $Q$ 与 `PA` 内直接证出 $not G$；此时若强行将 $G$ 设为公设，公理系统 $T + G$ 将立刻陷入矛盾并触发爆炸原理。@tab:trichotomy 概括了三种结局的精确元数学身份。

#block(breakable: false)[
#figure(
  caption: [基于例外偶数集 $cal(E)$ 的哥德巴赫命题三分判据（对比定理、假命题与相对独立公设）。],
  booktabs-table(
    columns: (1.45fr, 0.95fr, 2.0fr),
    header: ([例外集判定结果], [元数学身份], [对公理系统与标准模型的影响]),
    [标准自然数上证出 $cal(E)(NN) = emptyset$], [#strong[定理（真命题）]], [补空洞锁相已彻底排除反相共振，无需额外公设],
    [标准自然数上证出 $cal(E)(NN) != emptyset$（存在有限反例 $N_0 in NN$）], [#strong[假命题（被证伪，不可作公设）]], [有限计算即可在 $Q \/ upright("PA")$ 内证出 $not G$；强行设为公设将致系统矛盾爆炸],
    [给定一致公理 $T$，同时存在 $cal(E)(cal(M)_1) = emptyset$ 与 $cal(E)(cal(M)_2) != emptyset$ 的合法模型], [#strong[相对于 $T$ 的独立公设]], [若 $T supset.eq Q$，反例必位于非标准层 $M_2 without NN$，标准层仍有 $cal(E)(NN) = emptyset$（对 $Pi_3$ 公设 $E$ 则无此坍缩）],
  ),
) <tab:trichotomy>
]

= 剩余熵几何框架的潜力 <app:potential>

#[
#set par(spacing: 0.56em, leading: 0.69em)
#show figure: set block(above: 0.55em, below: 0.55em)
#show math.equation.where(block: true): set block(above: 0.52em, below: 0.52em)
#set list(spacing: 0.32em)

#remark(title: "定位与验证边界")[
  本附录汇集并提炼仓库后续探索（PR #6、#7、#8、#10）及推广版多轨道分析的核心数学成果，展示#strong[剩余熵几何]框架如何超出“改写猜想本身”，生成一批可证伪的目标、无条件的稀疏序列定理、跨问题对偶及跨领域诊断工具。本附录严格区分两类依据：代数、CRT、谐波插值、KL 桥接、Rényi 碰撞熵转移、传播矛盾、条件解码熵夹逼、缺额转移与奇偶切换停机族等核心均已在 `lean/GoldbachEntropy/MultiOrbit.lean`（14 条定理）与 `lean/GoldbachEntropy/Grimm.lean`（7 条定理）中零 `sorry` 形式化核验（共 21 条定理，见附录 D）；解析主/次弧积分与有限截断证明长度界仍显式依赖经典教材与文献结果（Siegel 与 Siegel–Walfisz 定理 [79]、Vaughan 次弧估计 [80]、Ramachandra–Shorey–Tijdeman 定理 [86] 与 Cook–Reckhow 框架 [87]）。未经同行评审的外部博客与网络手稿未纳入本附录正式参考文献。
]

== 三重等价表出与素数坐标扩维的精确信息代价

沿附录 H.3 的素数坐标系，记前 $k$ 个素数生成的乘法半群为 $S_k$（含空积 $1$）。其首个未覆盖正整数必为 $p_(k + 1)$（若最小遗漏数为合数，其真因子已能生成之）。对任意 $s > 0$，在 $S_k$ 上赋予吉布斯–欧拉概率分布 $P_(k, s) (n) = n^(-s) \/ Z_k (s)$，其中 $Z_k (s) = product_(j <= k) (1 - p_j^(-s))^(-1)$。此时各素因子指数彼此独立且服从几何分布；在 $s = 1$ 的形式极限下，$P_(k, 1) (p_j divides n) = 1 \/ p_j$，因此 $ln p_j$ 恰为“被 $p_j$ 整除”的自信息。将旧分布 $P_(k, s)$ 嵌入新坐标为零的超平面，则扩维前后的相对熵满足精确恒等式（`primeCoord_expansion_kl`）：
$ D(P_(k, s) || P_(k + 1, s)) = -ln(1 - p_(k + 1)^(-s)). $
对 $s > 1$ 取全素数分布 $P_s (n) = n^(-s) \/ zeta(s)$，因其余项为 $o(p_(k + 1)^(-s))$，故 $lim_(s -> infinity) (-s^(-1) ln D(P_(k, s) || P_s)) = ln p_(k + 1)$。这一关系把“扩增新素数轴”精确量化为信息代价（例如由 $2, 3$ 扩至 $5$ 时新增层占 $1\/5$，扩维相对熵为 $ln(5\/4)$）。

另一方面，在 $1 <= n < N$ 上任取非负非零权 $f$，令 $R f(n) = f(N - n)$、$P_- = (I - R) \/ 2$ 为反射奇子空间的正交投影，$Z = sum_n f(n)^2$、$P(n) = f(n)^2 \/ Z$、$P^R (n) = P(N - n)$，并置 $S_f (alpha) = sum_n f(n) e(n alpha)$（$e(t) = exp(2 pi i t)$）。则有如下连接圆法、奇投影与半阶 Rényi 散度的三重等价恒等式（后两等式已由 `reflection_bhattacharyya_id` 验证）：
$ 1 / Z integral_0^1 S_f (alpha)^2 e(-N alpha) dif alpha &= (chevron.l f, R f chevron.r) / Z = 1 - (2 norm(P_- f)_2^2) / Z \ &= sum_n sqrt(P(n) P^R (n)) = exp(-1 / 2 D_(1\/2) (P || P^R)). $
在模 $N$ 单位群上，反射奇子空间由 $chi(-1) = -1$ 的 Dirichlet 特征张成。进一步引入连续衰减权 $f_t (n) = exp(-t(Omega(n) - 1))$（$2 <= n <= N - 2, gcd(n, N) = 1$），因左右素因子向量支撑不交，$t -> infinity$ 时最小指数项占优，给出
$ lim_(t -> infinity) (D_(1\/2) (P_t || P_t^R)) / (2 t) = min_(2 <= n <= N - 2 \ gcd(n, N) = 1) (Omega(n) + Omega(N - n) - 2). $
由陈氏定理的计数形式 [5, 45]，该极限对充分大偶数只可能取值 $0$ 或 $1$，前者等价于存在不同素数的表示。这一恒等式将“谱奇投影”与“素数坐标 $ell^1$ 距离”严格焊接在一起。

== 五项可证伪算术相关性目标与筛法熵罚诊断

为把抽象的剩余熵公设转化为可与经典解析数论基准逐项比对的硬指标，@tab:five-targets 汇总并修正了 PR #6 提出的五项定量目标（统一采用有序表示计数 $r(N)$ 与 Hardy–Littlewood 主项 $M(N) = 2 C_2 product_(ell divides N, ell > 2) ((ell - 1) \/ (ell - 2)) N \/ (ln N)^2$）。

#block(breakable: false)[
#figure(
  caption: [剩余熵几何框架下的五项可证伪算术相关性目标及其修正定位。],
  booktabs-table(
    columns: (0.6fr, 1.5fr, 1.4fr, 1.7fr),
    align: (center, left, left, left),
    header: ([编号], [原始目标（PR #6）], [关键代数/信息界], [本框架下的修正定位与进展]),
    [1], [模 5 双通道抵消（$10 divides N$）：$Delta(N) = A - B = o(M)$], [$Delta^2 \/ (2 M T) <= J_5 <= Delta^2 \/ (M T) <= |Delta| \/ M$（`mod5_J_sandwich`）], [由 `kl_ideal_empirical_bridge` 显式弥合理想 $(1\/2, 1\/2)$ 与经验边际之差 $delta$；见 @tab:multiorbit-checks 与定理 I.1],
    [2], [跨尺度变化：$I_k - I_(k+1) = I(xi; Z | T_k) - I(xi; Z | eta, T_k)$], [附录 E 证实 $w$ 过大时稀疏性使 $hat(I)_w$ 反弹], [放弃 $k -> infinity$ 单调收缩预期，改写为 Tao 式总熵预算鸽巢引理：存在低增量好尺度 $k^*$],
    [3], [右支上界：$limsup hat(I) <= c ==> r <= (alpha(c) + o(1)) M$], [$psi(alpha(c)) = c$；$alpha(1) = e approx 2.7183$（对比 Lichtman [41] 的 $3.3907$）], [因 $hat(I) >= psi(s)$，反转用途为#strong[极端筛权重诊断]：度量推过 $s > 2$ 的伪权重必付的 $J + U$ 熵罚下界],
    [4], [平移构型（孪生素数）：$limsup hat(I)_("shift") <= 1$], [若成立则上界系数降至 $e$（对比 [41] 的 $3.2290$）], [同目标 3，用作平移奇偶障碍的定量诊断，不自动蕴含无穷多对孪生素数],
    [5], [逐点存在阈值：$K_w (N) > 0$ 且 $hat(I)_w (N) < 1$], [定理 A：$r^*(N) > 0$（严于 $limsup <= 1$）], [明确与均值结果（命题 F、命题 I.2）的分界；需额外传播机制（见 I.5）],
  ),
) <tab:five-targets>
]

特别地，目标 1 中的 `kl_ideal_empirical_bridge`（已形式化）保证：只要经验边际分布 $mu$ 在 $G$ 条好轨道上满足 $|ln(|G| mu_t)| <= delta$，则 $|D(nu || mu) - D(nu || u_G)| <= delta$；结合 Siegel–Walfisz 定理，在慢增模数 $W(N) <= (ln N)^3$ 下 $delta = O(exp(-c sqrt(ln N)))$，从而严格打通了理想等权参照 $J_W^("eq")$ 与命题 C′ 经验边际项 $J_w$。

== 推广版多轨道 Siegel 零点双抵消与极稀疏样本族定理

模 5（PR #7）是“交换对称不强制各好轨道相等”的最小素数模。本节将其系统推广至任意固定无平方因子偶模 $W = 2 ell_1 dots ell_k$（如 $W = 6, 10, 14, 30, 210, dots$），并严格厘清整除锁相条件 $W divides N$ 的作用边界。

记 $cal(N)_(X, W) = [X, 2 X] inter W ZZ$，$L = ln X$。对 $N in cal(N)_(X, W)$，好轨道集合恰为模 $W$ 单位群 $G = (ZZ \/ W ZZ)^times$（共 $phi(W)$ 条），且反射映射为 $t mapsto -t mod W$。记 $r_t (N)$ 为首项满足 $p equiv t (op("mod") W)$ 的有序素数对个数，$T(N) = sum_(t in G) r_t (N)$，理想等权分布相对熵为
$ J_W^("eq") (N) = T(N) / M(N) D( (r_t (N) \/ T(N))_(t in G) || (1 \/ phi(W))_(t in G) ) quad (T(N) > 0; T(N) = 0 "时取" 0). $
对 $cal(N)_(X, W)$ 上任意概率分布 $nu$ 及整数 $h >= 1$，记 $C_h (nu) = sum_m pi_h (m)^2 = e^(-H_2 (pi_h))$ 为 $h$ 次独立抽样之和的二阶 Rényi 碰撞概率。

#theorem(num: "I.1", title: "固定模多轨道 Siegel 零点双抵消与 Rényi 碰撞界")[
  固定无平方因子偶数 $W >= 6$。存在绝对常数 $c > 0$，使得对每个固定 $D > 0$、每个整数 $h >= 1$ 及 $cal(N)_(X, W)$ 上任意概率分布 $nu$，无条件地有
  $ bb(E)_nu [ J_W^("eq") (N) ] lt.double_(W, D) L^(-D) + L^2 ( X C_h (nu) exp(-c sqrt(L)) )^(1 \/ (2 h)), $
  且任意零均值对比 $Delta_c (N) = sum_(t in G) c_t r_t (N)$（$sum_(t in G) c_t = 0$）满足同阶上界 $bb(E)_nu (|Delta_c| \/ M) lt.double_(W, c, D) L^(-D) + L^2 (X C_h (nu) e^(-c sqrt(L)))^(1\/(2h))$。隐含常数与 $h, nu$ 无关，因使用 Siegel 定理 [79, 推论 11.15] 而非有效。
]

#proof[
  记 $S_t (alpha) = sum_(p <= 2 X, p equiv t (W)) e(p alpha)$，$F_c (alpha) = sum_(t in G) c_t S_t (alpha) S_(-t) (alpha)$，则正交性给出 $Delta_c (N) = integral_0^1 F_c (alpha) e(-N alpha) dif alpha$。取 $P = exp(eta sqrt(L))$（$eta > 0$ 足够小），主弧 $frak(M)$ 为既约 $a \/ q$（$q <= P$）旁半径 $P \/ X$ 的并，补集为次弧 $frak(m)$。

  #strong[(i) 主弧双抵消与三项全抵消.] 在主弧 $alpha = a \/ q + theta$ 上置 $Q = op("lcm")(q, W) <= W P$。由等差数列素数定理的例外零点统一形式 [79, 推论 11.10、11.15、11.20]，至多存在一个导子 $r <= W P$ 的本原实特征 $chi$ 贡献例外项 $V_beta$，于是 $S_t = U_t V_1 - V'_t V_beta + O(Q^2 X e^(-c_0 sqrt(L)) + sqrt(X))$。若某个奇素数 $ell divides W$ 满足 $ell^2 divides q$，平移 $u mapsto u + Q \/ ell$ 保持特征值与模 $W$ 余数而乘以非平凡相位，故 $U_t = V'_t = 0$。其余情形下令 $q = q_W d$（$q_W divides W$，且 $gcd(d, W \/ 2) = 1$），由 CRT 分解（`crt_unit_slice_sum`）及加性相位乘积公式（`addPhase_mul_reflect`），有 $U_t = C omega(t)$、$V'_t = D psi_W (t) omega(t)$，其中 $omega(t) omega(-t) = omega(0) = 1$，而实二次特征在 $W divides N$ 下满足 $psi_W (t) psi_W (-t) = psi_W (-1) in \{plus.minus 1\}$（`realChar_mul_reflect`）。

  代入零均值对比 $F_c$ 的主弧主项并应用 `multiOrbit_double_cancel`，#strong[$1 times 1$ 主项与 $beta times beta$ Siegel 平方项同时精确归零]，仅余交叉项
  $ -(C D (1 + psi_W (-1)) V_1 V_beta) sum_(t in G) c_t psi_W (t). $
  若 $gcd(r, W \/ 2) = 1$（$psi_W$ 为常函数）或 $psi_W (-1) = -1$（如 $W = 6, 14$），由 `multiOrbit_triple_cancel` 知交叉项亦#strong[恒为零]；其余情形下令 $r_W = gcd(r, W \/ 2) > 1$、$r_0 = r \/ r_W$（与 $W$ 的奇部互素），本原 Gauss 和界给出 $|D| <= O_W (sqrt(r_0) \/ phi(Q))$，对 $r_0 divides d <= P$ 求和与 $integral |V_1 V_beta| dif theta lt.double X \/ L^2$ 结合，得总贡献 $O_W ((X \/ L^2) (sqrt(r_0) \/ phi(r_0)) ln(2 P))$。再由 Siegel 定理 $1 - beta gt.double_epsilon r^(-epsilon)$ 与 $1 - beta < b \/ sqrt(L)$ 得 $r_0 gt.double_H L^H$，取 $H$ 足够大即压至 $O_(W, D) (X L^(-D - 2))$。

  #strong[(ii) 次弧与 Rényi 碰撞转移.] 由加性特征展开与 Vaughan 指数和估计 [80, 定理 3.1]（$Q_0 = floor(X \/ sqrt(P))$），得 $sup_(frak(m)) |F_c| lt.double_W X^2 exp(-c_1 sqrt(L))$，而 Parseval 给出 $norm(F_c)_1 lt.double_W X \/ L$。记 $Z(alpha) = sum_N nu(N) z_N e(-N alpha)$（$|z_N| <= 1$），正交性给出 $integral_0^1 |Z|^(2 h) dif alpha <= C_h (nu)$。应用 Hölder–Rényi 转移（离散形式已由 `holder_renyi_transfer` 验证）及 $M gt.double X \/ L^2$，即得 $|Delta_c| \/ M$ 之界；最后由多轨道均匀参照 $chi^2$ 上界（`multiOrbit_J_sandwich`）与 $|r_t - T \/ phi(W)| <= |Delta_(delta_t - 1\/phi(W))|$（当 $T = O(M)$）即推出 $bb(E)_nu [J_W^("eq")]$ 的同阶上界。
]

#strong[极稀疏应用（$X^(o(1))$ 牛顿幂和族）.] 沿用 PR #7 第 10 节的构造，取 $h = floor(L^(1\/3))$、$b = h p$（$p > h$ 为素数）、$m_a = sum_(j=1)^h [a^j]_p b^(j-1)$ 及 $N_a = N_0 + W m_a in cal(N)_(X, W)$。由无进位数字和唯一性（`baseEval_eq_iff` 与 `noCarry_digit_sums_eq`）及模 $p$ 上 Newton 恒等式，同和元组必具同一多重集，故 $C_h <= h! \/ p^h$ 且样本量仅 $p = exp((1 + o(1)) L^(2\/3)) = X^(o(1))$，仍满足 $bb(E)_a [J_W^("eq") (N_a)] lt.double_(W, D) L^(-D)$。

#remark(title: [非整除情形 $W divides.not N$ 的 Ramanujan 和障碍])[
  在亚指数主弧 $P = exp(eta sqrt(L))$ 下，$W divides N$ 并非纯粹为了行文方便。若某个奇素数 $ell divides gcd(r, W)$ 而 $ell divides.not N$，则 $chi_ell (t) chi_ell (N - t)$ 依赖于轨道 $t$，$beta times beta$ 平方项不再恒消。此时对 $a' in (ZZ \/ r_0 m ZZ)^times$ 求和会出现 Ramanujan 和因子 $r_0 |c_(r_0) (N)| \/ phi(r_0)^2 <= r_0 gcd(r_0, N) \/ phi(r_0)^2$，在典型 $N$（$gcd(r_0, N) <= r_0^(1\/2)$）上仍能衰减，但在刻意选取的 $r_0 divides N$ 子序列上却未必衰减。下节（I.4 节）表明，当碰撞熵给出 $1\/X$ 幂次节省时，可改用多项对数主弧彻底绕开 Siegel 零点。
]

== 二次稀疏序列与任意中心素数平方邻域的无条件全熵渐近

对于密度仅 $sqrt(X)$ 的二次稀疏序列，二阶碰撞概率 $C_2 (nu)$ 自带 $X^(-1)$ 量级节省，不再需要亚指数主弧 $P = exp(eta sqrt(L))$——仅需多项对数主弧 $P = L^C$ 即可压垮次弧！此时 $Q = op("lcm")(q, W(N)) <= L^(C + 3)$ 整体落入 #strong[Siegel–Walfisz 无例外项区域]，且无需 $W divides N$ 条件即可直接控制命题 C′ 的完整归一化剩余熵 $hat(I)_(w(m)) (m)$。

#proposition(num: "I.2", title: "二次稀疏序列与素数平方邻域的无条件全熵收敛")[
  设 $w(m) = max(1, floor(log_2 floor(log_2 m)))$，并固定任意 $D > 0$ 与 $beta > 0$：
  1. #strong[平方序列 $N = 2 m^2$：] 对 $X <= 2 m^2 <= 2 X$ 上的均匀样本，除至多 $O_D (L^(-D))$ 比例的例外样本外，其余样本同时满足 $r^*(N) gt.double N \/ (ln N)^2$、$J_(w(N)) (N) lt.double_D (ln N)^(-2 D)$ 与 $hat(I)_(w(N)) (N) = O(1 \/ w(N)^2) -> 0$。
  2. #strong[任意中心素数平方邻域 $m_p = N_0 + 2 p^2$（推广 PR #8）：] 对#emph[每个]充分大的偶数中心 $N_0$，令 $Y = sqrt(N_0) \/ (ln N_0)^beta$，在 $Y < p <= 2 Y$ 的素数上均匀取样，则除至多 $O_(beta, D) (L^(-D))$ 比例外，上述三式对中心 $N_0$ 一致成立。特别地，若 $10 divides N_0$ 且取 $m_p = N_0 + 10 p^2$，则按真实表示数归一化的模 5 失衡度 $b(m_p) = |Delta| \/ T$（$T = 0$ 时置 $1$）满足 $bb(E)_p b(m_p) lt.double_(beta, D) L^(-D)$。
]

#proof[
  记 $C_2$ 为样本分布的两样本和碰撞概率。对平方序列 $N = 2 m^2$，碰撞等价于 $a^2 - c^2 = d^2 - b^2$，零差贡献 $K^2$，非零差每侧至多 $tau(|k|)$，结合 $sum_(k <= X) tau(k)^2 lt.double X L^3$ 得 $C_2 lt.double L^3 \/ X$；对素数平方邻域 $m_p = N_0 + 2 p^2$（或 $10 p^2$），同理得 $C_2 lt.double L^(7 + 2 beta) \/ N_0$。取 $P = L^C$，对次弧使用 Vaughan 估计 [80] 与 $h = 2$ 的四次矩 Hölder 转移（`holder_renyi_transfer`），得 $bb(E)_nu |E_F (m)| lt.double_(A, beta) X L^(-A)$（$A$ 可任取大）。

  主弧上因 $W <= L^3$，有 $Q = op("lcm")(q, W) <= L^(C + 3)$，Siegel–Walfisz 定理 [79, 推论 11.20] 无例外零点项。由 `addPhase_mul_reflect` 与 `crt_unit_slice_sum`，$1 times 1$ 相位乘积 $omega(t) omega(m - t) = omega(m)$ 对所有 $Phi_W (m)$ 条好轨道恒定（#strong[无需 $W divides m$]）。将 $q = q_W q'$ 按 $gcd(q', W) = 1$ 与 $q_W divides W$ 分组，逐素数核验即得精确奇异级数恒等式
  $ 1 / (Phi_W (m)) sum_(q_W divides W) (mu(q_W q')^2 c_(q_W q') (m)) / (phi(q_W q')^2) = W / (phi(W)^2) dot (mu(q')^2 c_(q') (m)) / (phi(q')^2). $
  对总计数 $S^2$ 的截断奇异级数，拆出 $q = a b$（$a divides m, gcd(b, m) = 1$），内和满足 $sum_(b <= P\/a, (b, m)=1) mu(b) \/ phi(b)^2 >= 2 - product_(ell > 2)(1 + (ell - 1)^(-2)) >= 2 - e^(pi^2 \/ 24) > 0.491$，给出一致正下界 $T(m) gt.double m \/ (ln m)^2$。再由 Markov 不等式剔除 $O(L^(-D))$ 比例样本后，每条好轨道的配对计数误差均不超过 $O(m \/ L^(A\/2))$，直接代入命题 F 证明的第 3–5 步（附录 A.12）即得 $J_(w(m)) (m) lt.double_D (ln m)^(-2 D)$ 与 $hat(I)_(w(m)) (m) = O(1 \/ w(m)^2)$。
]

需要强调，密度为零的经典例外集定理（如命题 F 与 Montgomery–Vaughan [6] 的 $O(X^(1 - delta))$）对总基数仅 $sqrt(X)$ 的 $N = 2 m^2$ 完全失效，而命题 I.2 则无条件地确立了其上几乎所有点的完整剩余熵收敛。@tab:multiorbit-checks 报告了脚本 `paper/check_multiorbit.py` 的全部有限复核结果。

#block(breakable: false)[
#figure(
  caption: [附录 I 的有限代数恒等式、无进位碰撞上界与二次稀疏族数值复核（`paper/check_multiorbit.py`）。],
  booktabs-table(
    columns: (1.7fr, 1.3fr, 2.0fr),
    align: (left, left, left),
    header: ([检验项目], [样本 / 参数], [实测结果]),
    [$W divides N$ 双/三项抵消], [$W in \{6, 10, 14, 30\}, q <= 45$], [14,896 组全通过（1,872 组混合项非零）],
    [任意偶数 $1 times 1$ 与分组奇异级数], [$W in \{6, 10, 14, 30\}, q <= 45$], [37,680 组常性 + 150 组分组全通过],
    [三重表出与截断奇异级数下界], [$N <= 200$, 截断 $1..120$], [96 偶数全通过；下界 $>= 0.491322$],
    [牛顿幂和 $b = h p$ 无进位族], [$(h, p) = (5, 13)$（4 组全测）], [6,188 和；$C_5 = 0.000217 <= 5! \/ 13^5 = 0.000323$],
    [$W = 30$（8 轨道）牛顿样本族], [$N_0 = 555 thin 660, h = 3, p = 7$], [$min r^* =$ 13,452；均值 $hat(I)_(30) = 0.004351$, $J_(30)^("eq") = 0.000069$],
    [二次稀疏序列 $N = 2 m^2$], [$500 <= m <= 707$ ($K = 208$)], [$C_2 = 0.000050$, $min r^* =$ 4,550, 均值 $hat(I)_6 = 0.011573$, $hat(I)_(30) = 0.004224$],
    [素数平方邻域 $10^6 + 2 p^2$], [$Y < p <= 2 Y$ ($K = 14$)], [$C_2 = 0.010985$, $min r^* =$ 16,338, 均值 $hat(I)_6 = 0.012938$, $hat(I)_(30) = 0.004026$],
  ),
) <tab:multiorbit-checks>
]

== 从邻域均值到逐点中心的传播缺口与跨领域试验场

命题 I.2 已为每个足够大中心 $N$ 的稀疏邻域建立了极强的一致均值界，但“从邻域回到单个中心”仍存在清晰的逻辑断层。记 $V_N = bb(E)_p |b(N) - b(m_p)|$，由已形式化的 `anomaly_propagation_contradiction` 可得反三角不等式 $|V_N - b(N)| <= bb(E)_p b(m_p) lt.double_(beta, D) L^(-D)$，并得到一条可证伪的#strong[异常传播充分条件]：若对每个 $epsilon > 0$ 存在固定 $a > 0$，使一切充分大中心一旦满足 $b(N) >= epsilon$ 便至少有 $L^(-a)$ 比例的邻点满足 $b(m_p) >= epsilon \/ 2$，则取 $D > a$ 即可由 Markov 不等式导出矛盾并证得逐点 $b(N) -> 0$。然而，在已有均值界下该条件在逻辑上等价于 $b(N) -> 0$ 本身（反向因前件最终为空）；要突破这一步，必须依赖关于素数的额外算术传播机制，而单靠任何仅控制碰撞能量的抽象函数论皆无法排除孤立尖峰。

最后，剩余熵几何所提炼的“生成规则–几何坐标–信息量”三元组在邻近领域亦可充当统一的试验场：
- #strong[布尔约数立方体与平均谱陷阱（Tao [12]）：] 固定 $k >= 3$，取 $Q_k = product_(j=1)^k p_j$，其约数构成 $k$ 维布尔立方体，乘除素因子对应翻转坐标位。在 $N = 2 Q_k + 10 n$ 的镜像下定义 $f_n (d) = (-1)^(Omega(N - d))$，由 Tao 的对数平均两点 Chowla 定理 [12]，不同约数的交叉项在对数平均下归零，从而每个归一化 Walsh 系数平方的均值趋于 $2^(-k)$、平均影响量 $bb(E)_X^(log) [I(f_n)] -> k \/ 2$。然而“平均谱均匀”并不足以保证个体高熵（正如均匀随机抽取单一 Walsh 特征时，平均谱完全均匀而个体谱熵恒为零），这再次印证了从平均跨越到逐点所需的额外刚性。
- #strong[动力系统与布尔分析的平行边界：] 在 Furstenberg 的 $times 2, times 3$ 不变测度猜想 [81] 中，前两根素数轴在圆周上产生 $x mapsto 2^a 3^b x mod 1$；Rudolph 定理 [82] 证明了只要至少一个变换具有正的动力系统熵（且联合遍历），唯一无原子共同不变测度必为均匀 Lebesgue 测度，真正困难的壁垒恰好落在“零熵”情形。在理论计算机中，Friedgut–Kalai 的傅里叶熵与影响量猜想 [83] 则试图以布尔立方体的边界敏感度 $I(f)$ 控制频谱 Shannon 熵 $H(hat(f)^2)$。这些经典问题与二元哥德巴赫猜想共同表明：剩余熵几何的真正潜力，不在于替代深厚的专门技术，而在于把分散的“生成规则、覆盖对称性与反常传播缺口”投影到同一张精确可核验的坐标图上。

== 跨问题对偶与跨空间证明复杂度传递：以格林猜想为例

前述 I.1–I.5 节围绕“偶数镜像对折”检验了剩余熵几何；本节提炼 PR #10（`discussions/2026-12-27-grimm-proof-complexity/`）的成果，将同一框架横向迁移至格林（Grimm）猜想 [84]，展示其在#strong[跨问题对偶分类]、#strong[加乘度量扭曲诊断]与#strong[跨空间证明复杂度传递]三个维度上的统一解释力。

#strong[“争用 vs. 闪避”加乘对偶与离散跳变阈值.] 格林猜想 [84] 断言：对任意连续 $k$ 个正合数 $I = \{n + 1, dots, n + k\}$，总能为每个 $x in I$ 选出一个互不重复的质因数。将其视作二分整除关系 $R subset.eq I times N(I)$（$N(U) = union_(x in U) P(x)$），记最大匹配边数为 $nu(R)$、匹配缺额为 $d(R) = k - nu(R)$。由 Hall 婚姻定理 [85]，缺额恰等于任意局部素数轴集合 $S$ 的超额占用峰值：
$ d(R) = max_(U subset.eq I) (|U| - |N(U)|) = max_(S subset.eq N(I)) (|I inter cal(M)(S)| - |S|), $
其中 $cal(M)(S)$ 为素数集 $S$ 生成的乘法半群（含空积 $1$）。例如 $I = \{24, dots, 28\}$ 中 $S = \{2, 3\}$ 生成 $\{24, 27\}$ 已用满两个名额，故仅检查总素因数个数会漏掉局部拥挤冲突。在初等层面，当 $min I > op("lcm")(1, dots, k - 1)$ 时给每个 $x in I$ 分配满足 $p^a >= k$ 的素数幂底数即可得 $d(R) = 0$；特别地，标准自然数上的三项格林句 $D_3$ 恒成立（已由 `grimm_three_consecutive` 形式化核验）。

在信息论侧，对任意有限非空输入集 $X$（$|X| = k$）及逐点合法赋值 $f : X -> Y$，记纤维大小 $m_y = |f^(-1)(y)|$，定义以 $2$ 为底的最小条件解码熵
$ E(R) = min_f H_2 (U | f(U)) = 1 / k min_f sum_(y : m_y > 0) m_y log_2 m_y. $
若允许输出失败符号 $bot$，最优擦除解码错误率为 $cal(L)(R) = 1 - max_(f, g) bb(P)((U, f(U)) in R "且" g(f(U)) = U)$。

#proposition(num: "I.3", title: "格林条件解码熵夹逼、离散跳变阈值与跨空间缺额账本")[
  对任意有限非空关系 $R subset.eq X times Y$（$|X| = k$），设 $d(R) = k - nu(R)$：
  1. #strong[双侧夹逼与离散跳变：] 若每个输入至少有一个合法标签，则（`grimm_fiber_entropy_sandwich`）
     $ (2 d(R)) / k <= E(R) <= ((d(R) + 1) log_2 (d(R) + 1)) / k, $
     两界皆可取到。特别地，$E(R) = 0 <==> d(R) = 0$，且一旦 $E(R) < 2 \/ k$ 必有 $d(R) = 0$（`grimm_zero_deficiency_of_entropy_lt`）。
  2. #strong[最优擦除错误率与跨空间缺额转移：] 允许失败输出 $bot$ 时 $cal(L)(R) = d(R) \/ k$。若 $R_A subset.eq X times Y_A$ 与 $R_B subset.eq X times Y_B$ 之间存在标签映射 $h : Y_A -> Y_B$，除至多 $s$ 个例外输入外均有 $(x, y) in R_A ==> (x, h(y)) in R_B$，且碰撞损耗 $t = |Y_A| - |h(Y_A)|$，则（`deficiency_transfer_bound`）
     $ d(R_B) <= d(R_A) + s + t. $
]

其中 (1) 的下界由无微积分初等不等式 $4^(m - 1) <= m^m$（即 $m log_2 m >= 2(m - 1)$）逐纤维求和得到；上界由超可加性 $(1 + a) ln(1 + a) + (1 + b) ln(1 + b) <= (1 + a + b) ln(1 + a + b)$ 归纳得到。(2) 提示即使 $s + t = 1$（除以 $k$ 后趋零），也足以令满匹配破产——这与仅凭 $E(R) = O(1\/k)$ 仍无法排除 $d(R) = 1$ 的离散门槛完全呼应。@tab:grimm-goldbach-duality 将格林猜想与二元哥德巴赫猜想并置在同一解码账本下。

#block(breakable: false)[
#figure(
  caption: [统一解码框架下的“闪避型”与“争用型”加乘对偶对比。],
  booktabs-table(
    columns: (1.05fr, 1.15fr, 1.35fr, 1.45fr),
    align: (left, left, left, left),
    header: ([问题], [输入与合法标签], [亏空来源（失败几何）], [对应的信息论判据]),
    [二元哥德巴赫], [偶数 $m >= 4$；\ 素数对 $(p, q)$，$p + q = m$], [#strong[闪避／空置型]：不同输入标签集合互不交，失败源于存在空行 $r(m) = 0$], [单侧散度 $hat(I)_w^-(N) < 1$（命题 E）或擦除损失 $cal(L)(R) = 0$],
    [格林猜想], [连续合数 $x in I$；\ 整除 $x$ 的质因数 $p divides x$], [#strong[争用／拥挤型]：每行非空，失败源于局部多行共享过少素数轴], [解码熵 $E(R) < 2 \/ k$（命题 I.3）或 Hall 缺额 $d(R) = 0$],
  ),
) <tab:grimm-goldbach-duality>
]

#strong[两把尺子的双向无界扭曲与局部反扭曲定理.] 在正整数集 $NN_(>0)$ 上对比两把自然度量：加性 $+1$ 步距 $d_+(a, b) = |a - b|$ 与附录 H.3 素数坐标空间上的乘除 $ell^1$ 步距 $d_times (a, b) = sum_p |v_p (a) - v_p (b)|$。二者在恒等映射下出现双向无界扭曲：$(8, 9)$ 处 $d_+ = 1$ 而 $d_times = 5$；$(8, 16)$ 处 $d_+ = 8$ 而 $d_times = 1$；对任意素数 $p$，$(1, p)$ 处 $d_times = 1$ 而 $d_+ = p - 1$，故不存在任何线性上界 $d_+ <= a d_times + b$（`no_linear_bound_add_by_mul`）。在此视角下，Ramachandra–Shorey–Tijdeman 定理 [86]（$n$ 充分大且 $k <= c (ln n \/ ln ln n)^3$ 时格林猜想成立）恰是一条#strong[局部反扭曲定理]，量化了低维素数坐标生成的 $S$-光滑格点无法在极短加法区间内无限拥挤。

#pagebreak()

#strong[弱公理底座校准、平均损失盲区与跨空间证明长度守恒.] 最后，从元数学与证明复杂度视角审视 PR #10 揭示了三条关键边界：
1. #emph[弱基底同败不等于强系统等难：] 在附录 H.2 的 Shepherdson `IOpen` 模型 $ZZ plus.o QQ_("rc")[QQ_(<0)]^(>= 0)$ [68, 77] 中，仅标准素数为不可约元，无穷大元 $H = t^(-1)$ 被所有标准正整数整除。因此不仅偶哥德巴赫句 $G$ 在 $2 H$ 处失败，连标准自然数上平凡成立的三项格林句 $D_3$ 也在 $H + 2, H + 3, H + 4$（可用素因数标签依次为 $\{2\}, \{3\}, \{2\}$，$d = 1$）处同步失败，即 `IOpen` $tack.r.not G$ 且 `IOpen` $tack.r.not D_3$。这警示不可将弱算术模型上的共同不可证性外推为 `PA` 或 `ZFC` 下的难度等价。
2. #emph[奇偶切换停机族与平均损失盲区：] 对空输入程序编号 $e$，置 $h = t + 2$（若在步 $t$ 首次停机，否则 $h = infinity$），在每个相邻对 $\{2n, 2n + 1\}$（$n >= 1$）中当 $h <= n < 2h$ 时取奇数、否则取偶数，得自然密度 $1\/2$、相邻间距 $<= 3$ 的可计算集合 $A_e$。则 $h = infinity$ 时 $A_e + A_e$ 覆盖全部偶数 $>= 4$（`halting_sumset_all_even_of_none`）；$h < infinity$ 时精确遗漏 $\{4h - 2, 4h\}$（`halting_sumset_exact_missing`）。于是在 $J_N = \{4, dots, 4N\}$ 上平均错误率 $cal(L)_e (N) = 2 bold(1)_(h <= N) \/ (2N - 1) <= 2 \/ (2N - 1) -> 0$ 一致归零，却仍掩盖了 $Pi_1^0$-完全的停机判定问题 $\{e : forall N, d_e (N) = 0\}$；取搜索 `PA` 矛盾证明的程序 $e_(op("Con")("PA"))$ 时，每个有限截断均可在 `PA` 内核验，而全称覆盖句却不可证于 `PA`。
3. #emph[Cook–Reckhow 框架下的三空间证明长度传递：] 在允许引用前行的 Hilbert 式一阶演算 $T$ 中 [87]，将数码 $overline(N)$ 以二进制倍增项编码（长度 $ell(N) = Theta(log_2 (N + 2))$），记 $L_T (P(overline(N)))$ 为 $P(overline(N))$ 的最短 $T$-证明符号数。若存在固定统一证明 $T tack.r forall x (P(x) <==> Q(x))$，则两族截断句的证明长度仅差对数级开销：
   $ |L_T (P(overline(N))) - L_T (Q(overline(N)))| <= c ell(N) + c. $
   将三类表示——#strong[空间 A]（生成与停机轨迹）、#strong[空间 B]（匹配／和集覆盖 $d = 0$）与#strong[空间 C]（零剩余熵／无损解码）——并列审视时，人工族 $A_e$ 上 A、B、C 三向皆已以 $O_e (log(N + 2))$ 损耗打通；而在真实素数上，#strong[B $arrow.l.r$ C] 已通过命题 E 与命题 I.3 的等价刻画零损耗打通，真正尚未弥合的证明复杂度前沿恰好聚焦于 #strong[A（$+1$ 补空洞生成刚性）$arrow.r$ B/C] 这一步。
]

#heading(level: 1, numbering: none)[参考文献]

#bib-item(1)[G. H. Hardy, J. E. Littlewood. Some problems of 'Partitio numerorum'; III: On the expression of a number as a sum of primes. #emph[Acta Mathematica] 44 (1923), 1–70.]
#bib-item(2)[G. H. Hardy, J. E. Littlewood. Some problems of 'Partitio numerorum' (V): A further contribution to the study of Goldbach's problem. #emph[Proc. London Math. Soc.] (2) 22 (1924), 46–56.]
#bib-item(3)[I. M. Vinogradov. Representation of an odd number as a sum of three primes (in Russian). #emph[Doklady Akad. Nauk SSSR] 15 (1937), 291–294.]
#bib-item(4)[H. A. Helfgott. Major arcs for Goldbach's problem, arXiv:1305.2897 (2013); The ternary Goldbach problem, arXiv:1501.05438 (2015).]
#bib-item(5)[J. Chen (陈景润). On the representation of a larger even integer as the sum of a prime and the product of at most two primes. #emph[Scientia Sinica] 16 (1973), 157–176.]
#bib-item(6)[H. L. Montgomery, R. C. Vaughan. The exceptional set of Goldbach's problem. #emph[Acta Arithmetica] 27 (1975), 353–370.]
#bib-item(7)[T. Oliveira e Silva, S. Herzog, S. Pardi. Empirical verification of the even Goldbach conjecture and computation of prime gaps up to $4 dot 10^(18)$. #emph[Mathematics of Computation] 83 (2014), 2033–2060.]
#bib-item(8)[E. Bombieri. On the large sieve. #emph[Mathematika] 12 (1965), 201–225.]
#bib-item(9)[J. Friedlander, H. Iwaniec. #emph[Opera de Cribro]. AMS Colloquium Publications 57, 2010.]
#bib-item(10)[J. Friedlander, H. Iwaniec. The polynomial $X^2 + Y^4$ captures its primes. #emph[Annals of Mathematics] 148 (1998), 945–1040.]
#bib-item(11)[D. R. Heath-Brown. Primes represented by $x^3 + 2 y^3$. #emph[Acta Mathematica] 186 (2001), 1–84.]
#bib-item(12)[T. Tao. The logarithmically averaged Chowla and Elliott conjectures for two-point correlations. #emph[Forum of Mathematics, Pi] 4 (2016), e8. arXiv:1509.05422.]
#bib-item(13)[K. Matomäki, M. Radziwiłł. Multiplicative functions in short intervals. #emph[Annals of Mathematics] 183 (2016), 1015–1056.]
#bib-item(14)[B. Green, T. Tao. The primes contain arbitrarily long arithmetic progressions. #emph[Annals of Mathematics] 167 (2008), 481–547.]
#bib-item(15)[S. Preobrazhenskiĭ, T. Preobrazhenskaya. Correlations of the Möbius and Liouville functions and the twin prime conjecture. arXiv:1405.0682 (preprint).]
#bib-item(16)[D. H. J. Polymath. Variants of the Selberg sieve, and bounded intervals containing many primes. #emph[Research in the Mathematical Sciences] 1 (2014), article 12.]
#bib-item(17)[A. O. Bender. Representing an element in $FF_q [t]$ as the sum of two irreducibles. #emph[Mathematika] 60 (2014), 166–182.]
#bib-item(18)[W. Sawin, M. Shusterman. On the Chowla and twin primes conjectures over $FF_q [T]$. #emph[Annals of Mathematics] 196 (2022), 457–506.]
#bib-item(19)[J. Tate. Fourier analysis in number fields and Hecke's zeta-functions (1950 thesis). In J. W. S. Cassels, A. Fröhlich (eds.), #emph[Algebraic Number Theory], Academic Press, 1967, 305–347.]
#bib-item(20)[J.-B. Bost, A. Connes. Hecke algebras, type III factors and phase transitions with spontaneous symmetry breaking in number theory. #emph[Selecta Mathematica (N.S.)] 1 (1995), no. 3, 411–457.]
#bib-item(21)[A. Connes, C. Consani. The Arithmetic Site. #emph[C. R. Math. Acad. Sci. Paris] 352 (2014), 971–975.]
#bib-item(22)[J. Borger. $Lambda$-rings and the field with one element. arXiv:0906.3146 (2009).]
#bib-item(23)[A. Granville. Harald Cramér and the distribution of prime numbers. #emph[Scandinavian Actuarial Journal] 1995, no. 1, 12–28.]
#bib-item(24)[H. Maier. Primes in short intervals. #emph[Michigan Math. J.] 32 (1985), 221–225.]
#bib-item(25)[H. Davenport. #emph[Multiplicative Number Theory], 3rd ed. Graduate Texts in Mathematics 74, Springer, 2000.]
#bib-item(26)[T. M. Cover, J. A. Thomas. #emph[Elements of Information Theory], 2nd ed. Wiley, 2006.]
#bib-item(27)[Lean FRO and Mathlib Initiative. Joint statement on the formal proof of the Riemann Hypothesis (2026-11-21), leanprover-community blog.]
#bib-item(28)[G. Pólya. Heuristic reasoning in the theory of numbers. #emph[The American Mathematical Monthly] 66 (1959), no. 5, 375–384.]
#bib-item(29)[N. G. Chudakov. On the Goldbach problem. #emph[Doklady Akad. Nauk SSSR] 17 (1937), 335–338.]
#bib-item(30)[J. G. van der Corput. Sur l'hypothèse de Goldbach pour presque tous les nombres pairs. #emph[Acta Arithmetica] 2 (1937), 266–290.]
#bib-item(31)[T. Estermann. On Goldbach's problem: proof that almost all even positive integers are sums of two primes. #emph[Proc. London Math. Soc.] (2) 44 (1938), 307–314.]
#bib-item(32)[K. Matomäki, M. Radziwiłł, T. Tao. Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges. #emph[Proc. London Math. Soc.] (DOI 10.1112/plms.12181). arXiv:1707.01315.]
#bib-item(33)[W. Banks, K. Ford, T. Tao. Large prime gaps and probabilistic models. arXiv:1908.08613.]
#bib-item(34)[I. Kontoyiannis. Some information-theoretic computations related to the distribution of prime numbers. arXiv:0710.4076 (2007).]
#bib-item(35)[E. Bombieri. The asymptotic sieve. #emph[Rend. Accad. Naz. XL] (5) 1–2 (1976), 243–269.]
#bib-item(36)[Yu. V. Linnik. #emph[Mat. Sbornik N.S.] 74(32) (1953) (in Russian; cited via Johnston–Trudgian [38]).]
#bib-item(37)[D. R. Heath-Brown, J.-C. Puchta. Integers represented as a sum of primes and powers of two. arXiv:math/0201299 (2002).]
#bib-item(38)[D. R. Johnston, T. Trudgian. An update on the Linnik–Goldbach problem. arXiv:2605.17825 (preprint).]
#bib-item(39)[J. Li, J. Liu (李嘉旻、刘建亚). Theorem $(1+1.9)$ on the Goldbach conjecture. arXiv:2606.05224 (preprint).]
#bib-item(40)[J. Wang, T. Zhu, X. Song. The $(1 + 1.745928)$ bound in Goldbach's problem via a quadratic refinement of Chen's weight. arXiv:2612.04863 (preprint).]
#bib-item(41)[J. D. Lichtman. Primes in arithmetic progressions to large moduli, and Goldbach beyond the square-root barrier. arXiv:2309.08522 (preprint).]
#bib-item(42)[J. Pintz, I. Z. Ruzsa. On Linnik's approximation to Goldbach's problem. I (2003); II (2020) (cited via Li–Liu [43]).]
#bib-item(43)[H. Li, Z. Liu. 6 powers of 2 in the Linnik–Goldbach problem. arXiv:2610.15784 (preprint).]
#bib-item(44)[Z. Guo, N. Z. Li, Z. Luo, Z. Shen, Z. Yan. An explicit threshold for $(1+1.70)$ in Goldbach's problem and a bound for all even integers. arXiv:2612.04463 (preprint).]
#bib-item(45)[J. Wu. Chen's double sieve, Goldbach's conjecture and the twin prime problem. arXiv:0705.1652 (published 2004).]
#bib-item(46)[M. Presburger. Über der Vollständigkeit eines gewissen Systems der Arithmetik ganzer Zahlen, in welchen die Addition als einzige Operation hervortritt. #emph[Comptes Rendus du I Congrès des Mathématiciens des Pays Slaves], Varsovie 1929 (1930), 92–101.]
#bib-item(47)[A. Mostowski. On direct products of theories. #emph[Journal of Symbolic Logic] 17 (1952), no. 1, 1–31.]
#bib-item(48)[K. Gödel. Über formal unentscheidbare Sätze der Principia Mathematica und verwandter Systeme I. #emph[Monatshefte für Mathematik und Physik] 38 (1931), 173–198.]
#bib-item(49)[A. Tarski, A. Mostowski, R. M. Robinson. #emph[Undecidable Theories]. North-Holland, 1953.]
#bib-item(50)[M. S. Pinsker. #emph[Information and Information Stability of Random Variables and Processes]. Holden-Day, 1964 (Russian original 1960).]
#bib-item(51)[M. L. Stein, S. M. Ulam, M. B. Wells. A visual display of some properties of the distribution of primes. #emph[The American Mathematical Monthly] 71 (1964), no. 5, 516–520.]
#bib-item(52)[P. T. Bateman, R. A. Horn. A heuristic asymptotic formula concerning the distribution of prime numbers. #emph[Mathematics of Computation] 16 (1962), 363–367.]
#bib-item(53)[M. Kac. #emph[Statistical Independence in Probability, Analysis and Number Theory]. Carus Mathematical Monographs 12, MAA / Wiley, 1959.]
#bib-item(54)[P. Erdős, M. Kac. The Gaussian law of errors in the theory of additive number theoretic functions. #emph[American Journal of Mathematics] 62 (1940), 738–742.]
#bib-item(55)[P. Erdős, E. Szemerédi. On sums and products of integers. In #emph[Studies in Pure Mathematics: To the Memory of Paul Turán], Birkhäuser, 1983, 213–218.]
#bib-item(56)[J. Solymosi. Bounding multiplicative energy by the sumset. #emph[Advances in Mathematics] 222 (2009), no. 2, 402–408. arXiv:0806.1040.]
#bib-item(57)[P. Sarnak. Three lectures on the Möbius function, randomness and dynamics. Lecture notes, Institute for Advanced Study, 2011.]
#bib-item(58)[S. Chowla. #emph[The Riemann Hypothesis and Hilbert's Tenth Problem]. Gordon and Breach, 1965.]
#bib-item(59)[B. Green, T. Tao. The Möbius function is strongly orthogonal to nilsequences. #emph[Annals of Mathematics] 175 (2012), no. 2, 541–566.]
#bib-item(60)[T. Tao, J. Teräväinen. Odd order cases of the logarithmically averaged Chowla conjecture. #emph[Journal de Théorie des Nombres de Bordeaux] 30 (2018), no. 3, 997–1015. arXiv:1710.02112.]
#bib-item(61)[Th. Skolem. Einige Bemerkungen zur axiomatischen Begründung der Mengenlehre. In #emph[Proc. 5th Scandinavian Mathematical Congress], Helsinki, 1922 (1923), 217–232.]
#bib-item(62)[H. Huber. Zur analytischen Theorie hyperbolischer Raumformen und Bewegungsgruppen. #emph[Mathematische Annalen] 138 (1959), 1–26.]
#bib-item(63)[A. Selberg. Harmonic analysis and discontinuous groups in weakly symmetric Riemannian spaces with applications to Dirichlet series. #emph[Journal of the Indian Mathematical Society] 20 (1956), 47–87.]
#bib-item(64)[A. Weil. #emph[Sur les courbes algébriques et les variétés qui s'en déduisent]. Hermann, 1948.]
#bib-item(65)[A. Connes. Trace formula in noncommutative geometry and the zeros of the Riemann zeta function. #emph[Selecta Mathematica (N.S.)] 5 (1999), 29–106. arXiv:math/9811068.]
#bib-item(66)[L.-K. Hua (华罗庚). #emph[谈谈与蜂房结构有关的数学问题] (On Mathematical Problems Related to the Honeycomb Structure). Science Press (科学出版社), Beijing, 1964.]
#bib-item(67)[E. Frenkel. #emph[Love and Math: The Heart of Hidden Reality]. Basic Books, New York, 2013 (Chinese transl. by X. Hu, #emph[爱与数学：隐藏在现实核心中的美], CITIC Press, Beijing, 2016).]
#bib-item(68)[J. C. Shepherdson. A non-standard model for a free variable fragment of number theory. #emph[Bulletin de l'Académie Polonaise des Sciences, Série des Sciences Mathématiques, Astronomiques et Physiques] 12 (1964), 79–86.]
#bib-item(69)[J. Paris, L. Harrington. A mathematical incompleteness in Peano Arithmetic. In J. Barwise (ed.), #emph[Handbook of Mathematical Logic], North-Holland, Amsterdam, 1977, 1133–1142.]
#bib-item(70)[R. Kaye. #emph[Models of Peano Arithmetic]. Oxford Logic Guides 15, Clarendon Press / Oxford University Press, Oxford, 1991.]
#bib-item(71)[V. Strassen. The asymptotic spectrum of tensors. #emph[Journal für die reine und angewandte Mathematik] 384 (1988), 102–152.]
#bib-item(72)[OpenAI. Euclidean geometry in the asymptotic spectrum of tensors (2026-11-24); Arithmetic tensor geometry, and Adelic comparison for tensors and Hodge filtrations (2026-12-11/12). Unrefereed preprints in #link("https://github.com/openai/math")[github.com/openai/math] (2026).]
#bib-item(73)[T. Eto. The integers we thought we knew: Arithmetic tensor geometry through the proofs of Alpöge and OpenAI. arXiv:2612.39031 (preprint, 2026).]
#bib-item(74)[P. Feng. Arithmetic tensor geometry and the cost of sharing information. arXiv:2612.21913 (preprint, 2026).]
#bib-item(75)[H. Bohr. Über die Bedeutung der Potenzreihen unendlich vieler Variabeln in der Theorie der Dirichletschen Reihen $sum a_n \/ n^s$. #emph[Nachrichten von der Gesellschaft der Wissenschaften zu Göttingen, Mathematisch-Physikalische Klasse] (1913), 441–488.]
#bib-item(76)[A. Beurling. Analyse de la loi asymptotique de la distribution des nombres premiers généralisés. I. #emph[Acta Mathematica] 68 (1937), 255–291.]
#bib-item(77)[D. Biljakovic, M. Kochetov, S. Kuhlmann. #link("https://www.math.uni-konstanz.de/~kuhlmann/downloads/EXP_INT8.pdf")[Primes and irreducibles in truncation integer parts of real closed fields]. In #emph[Logic, Algebra and Arithmetic], Lecture Notes in Logic 26 (2006), 42–64.]
#bib-item(78)[J. Salmensuu. The Goldbach conjecture with summands in arithmetic progressions. #emph[The Quarterly Journal of Mathematics] 73 (2022), no. 4, 1375–1401. arXiv:2106.00778.]
#bib-item(79)[H. L. Montgomery, R. C. Vaughan. #emph[Multiplicative Number Theory I. Classical Theory]. Cambridge Studies in Advanced Mathematics 97, Cambridge University Press, Cambridge, 2007.]
#bib-item(80)[R. C. Vaughan. #emph[The Hardy–Littlewood Method], 2nd ed. Cambridge Tracts in Mathematics 125, Cambridge University Press, Cambridge, 1997.]
#bib-item(81)[H. Furstenberg. Disjointness in ergodic theory, minimal sets, and a problem in Diophantine approximation. #emph[Mathematical Systems Theory] 1 (1967), 1–49.]
#bib-item(82)[D. J. Rudolph. $times 2$ and $times 3$ invariant measures and entropy. #emph[Ergodic Theory and Dynamical Systems] 10 (1990), no. 2, 395–406.]
#bib-item(83)[E. Friedgut, G. Kalai. Every monotone graph property has a sharp threshold. #emph[Proceedings of the American Mathematical Society] 124 (1996), no. 10, 2993–3002.]
#bib-item(84)[C. A. Grimm. A conjecture on consecutive composite numbers. #emph[The American Mathematical Monthly] 76 (1969), no. 10, 1126–1128.]
#bib-item(85)[P. Hall. On representatives of subsets. #emph[Journal of the London Mathematical Society] 10 (1935), no. 1, 26–30.]
#bib-item(86)[K. Ramachandra, T. N. Shorey, R. Tijdeman. On Grimm's problem relating to factorisation of a block of consecutive integers. #emph[Journal für die reine und angewandte Mathematik] 273 (1975), 109–124.]
#bib-item(87)[S. A. Cook, R. A. Reckhow. The relative efficiency of propositional proof systems. #emph[Journal of Symbolic Logic] 44 (1979), no. 1, 36–50.]
