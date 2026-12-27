# An Extremely Stupid Conditional Proof of the Goldbach Conjecture with Large Language Models

### 一个借助多个大语言模型完成的、极其愚蠢的哥德巴赫猜想条件证明

*A Local–Global Residual Entropy Postulate, Its Relaxation Coordinate System, and the Spectrum of Additive–Multiplicative Conjectures*

*局部–整体剩余熵公设、放宽坐标系与加乘耦合猜想谱系*

[中文说明](#中文说明) | [English](#english) | [PDF 论文 / Paper](paper/extremely-stupid-proof.pdf) | [Lean 4 形式化 / Proofs](lean/)

---

## 中文说明

### 项目简介

本项目由 Allen（林懿伦）与多个大语言模型（Claude、ChatGPT、DeepSeek、GLM-5.4、Kimi、Gemini 及豆包［Doubao］手机 App）借助协同工具 [mobe](https://github.com/Hyprial/mobe/) 等协作完成，包含学术论文（Typst 源码与 PDF 成稿）、Lean 4 形式化证明、数值复现脚本与完整讨论记录。

**本文不宣称无条件证明二元哥德巴赫猜想。** 核心工作围绕三条主线展开：
1. **条件推演与极小等价核**：提出单向的“局部–整体剩余熵公设”（在扣除小素数余数分片后，镜像 $n \mapsto N - n$ 两侧素性变量的条件互信息经归一化后趋于 $0$），由此导出充分大偶数的哥德巴赫表示及二元 Hardy–Littlewood 公式（定理 A/B 与引理 K）。命题 E 的判据逐点等价于存在两个不同素数的表示。普通表示还要计入 $p+p$。
2. **四维可视化放宽坐标系**：以熵公设为原点，将三素数圆法、陈氏“1 + 2”、Bombieri–Vinogradov、广义黎曼猜想（GRH）与函数域结果统一排布在同一放宽坐标系下，并借助三类显式反例（稀疏删除集合、$\mathbb{F}_2[t]$ 中的 $t^2 + t$、Selberg 奇偶伪权重）刻画各方向的障碍边界。
3. **一般加乘耦合公设树与“数形结合”人机协同**：将镜像构型推广至一般 $k$ 分量算术构型（定理 A\*），把孪生素数、$k$ 元组与 Bateman–Horn 纳入同一 $\Pi_3$ 公设树，阐明 $\Pi_1$ 独立性陷阱；同时探索由人类提出跨维度坐标、AI 在“数”（Lean 4 与数值工具）和“形”（空间图景与坐标系）两个方向协同搭桥的研究范式。

### 论文与非数学专业导读

- **[PDF 成稿](paper/extremely-stupid-proof.pdf)**（49 页，含中英文摘要、MSC 2020 `11P32, 94A17, 11N36, 03F30`、三线表、编号公式、8 幅示意图、独立分页后记与附录 A–I 及 87 条核实文献；这套结合覆盖塔投影、反射对合与 KL/Rényi 剩余散度的统一框架简称为**剩余熵几何** / *Residual Entropy Geometry*）
  - **推荐入口（非数学专业 / 跨领域读者）**：可直接从 **附录 G（PDF 第 36–38 页）** 开始阅读，其中包含全文通俗导读（TL;DR）及 15 个核心概念的科普释义；将加乘独立或哥德巴赫猜想证为相对独立公设的三步模型论路线图、广义步进与无穷维素数坐标图景及“零密度例外集对空集”三分判据见 **附录 H（PDF 第 39–41 页）**；汇集 PR #6–#8、#10 与推广版多轨道 Siegel 零点双抵消、二次稀疏序列无条件全熵渐近（含 $N = 2m^2$ 与素数平方邻域）、以及格林猜想对偶与跨空间证明复杂度传递（I.6）的 **《剩余熵几何框架的潜力》** 见 **附录 I（PDF 第 42–47 页）**。
- **[论文主文件](paper/extremely-stupid-proof.typ)**（基于自包含模板 [paper/academic-template.typ](paper/academic-template.typ)）
- 编译命令（需 Noto Serif CJK SC 与 Noto Sans CJK SC 字体）：
  ```bash
  typst compile paper/extremely-stupid-proof.typ paper/extremely-stupid-proof.pdf
  ```

### Lean 4 形式化验证

见 [Lean 4 形式化说明](lean/README.md)（**Lean 4.37.1 + Mathlib v4.37.1**，`lake build` 通过，**零 `sorry`、零自定义公理**；`Check.lean` 打印审计的 47 条核心定理仅依赖 `[propext, Classical.choice, Quot.sound]`）：

- `lean/GoldbachEntropy/Basic.lean`：核心下界、定理 A、推论 A′/A″、定理 B（以引理 K 为显式前提）与命题 C 单片 $\chi^2$ 上界。
- `lean/GoldbachEntropy/Slim.lean`：命题 E（公设的三步极小化、$N = 10$ 严格削弱见证及最小核心与约化表示存在性的双向等价）。
- `lean/GoldbachEntropy/General.lean`：一般 $k$ 分量构型上的定理 A\*（两格数据处理不等式、相对熵下界、存在性、渐近稳定性）与单片 $2 \times 2$ 相对熵链式分解。
- `lean/GoldbachEntropy/Decomp.lean`：命题 C′（初等无微积分有限分布 Pinsker 不等式、总量–分布精确分解 $\hat{I} = \psi(s) + J + U$、余项上界与二元渐近充要条件）。
- `lean/GoldbachEntropy/MultiOrbit.lean`：附录 I.1–I.5（14 条核心定理：CRT 单位群切片分解、反射相位与实二次特征无关性、零均值双/三项精确抵消、理想与经验参照 KL 桥接、模 5 与多轨道夹逼、初等 Hölder–Rényi 碰撞熵转移、无进位数字和唯一性、反射奇投影–Bhattacharyya 恒等式、素数坐标扩维相对熵与异常传播矛盾）。
- `lean/GoldbachEntropy/Grimm.lean`：附录 I.6（7 条核心定理：标准自然数上的三项格林句 `D₃`、条件解码熵无微积分双侧夹逼、离散跳变阈值、跨空间标签变换匹配损耗界、加乘度量无线性互控、未停机全覆盖及奇偶切换停机族精确遗漏集 `{4h − 2, 4h}`）。

```bash
cd lean
lake exe cache get   # 可选：下载 Mathlib 预编译缓存
lake build
```

### 数值计算与绘图脚本

- `python3 paper/check_kl_converse.py`（纯 Python 标准库）复核第 6.3 节的三变量反例。固定边际、保持三者同时发生的概率不变，所有格的相对误差趋零，归一化相对熵仍可趋于 $1/2$。
- `python3 paper/check_multiorbit.py`（纯 Python 标准库）复核附录 I.1–I.5 的 $W \mid N$ 双/三项抵消（14,896 组）、任意偶数 $1 \times 1$ 常性与奇异级数分组恒等式（37,680 + 150 组）、三重表出与截断奇异级数正下界、牛顿幂和无进位碰撞概率以及 $N = 2m^2$ 与 $10^6 + 2p^2$ 两类二次稀疏族数值统计。
- `python3 discussions/2026-12-27-grimm-proof-complexity/check.py`（纯 Python 标准库）复核附录 I.6 的格林猜想匹配缺额、条件解码熵夹逼、标签重映射亏损与奇偶切换停机族精确遗漏集。
- `paper/compute_info.py`（可选 `numpy`，无 `numpy` 时自动回退至纯 Python 标准库）：计算指定偶数 $N$ 与分辨率 $w$ 下的归一化剩余信息量 $\hat{I}_w(N)$ 及其命题 C′ 精确分解（$\psi(s), J, U$）；`--diagnose` 模式额外运行 $N = 10^6$ 变模数分解与反射对称固定边际随机置换基线校准。
  ```bash
  python3 paper/compute_info.py 1000000 1000002 10000000 30030000
  python3 paper/compute_info.py --diagnose
  ```
- `paper/ulam_check.py`（纯 Python 标准库）：按 Hardy–Littlewood 猜想 F 检验三个二次多项式在 $n \le 10^6$ 上的素数计数。
  ```bash
  python3 paper/ulam_check.py
  ```
- `paper/figures/`：8 幅 SVG 示意图及其生成脚本 `make_figures.py`。

### 讨论记录、专题研究稿与引用说明

- [2026-12-26 part 1 原始对话](discussions/2026-12-26-part1-原始对话.txt)：从猜想含义出发，讨论“寻找广义结构并建立闭合桥”。
- [2026-12-26 part 2 继续讨论](discussions/2026-12-26-part2-继续讨论.md)：广义素数结构、奇偶性障碍、GRH、阿代尔视角、覆盖塔与螺线管、$\mathbb{F}_2[t]$ 对比、熵与接触面。
- [2026-12-26 收敛总结](discussions/2026-12-26-summary-收敛.md)：局部–整体原理、接触面与特性清单 P、余数通道拉链式错位、纯筛法/GRH 的奇偶边界、三步削弱与四维放宽方向。
- [五项算术相关性目标（PR #6）](paper/entropy-correlation-targets.md)：围绕剩余熵几何提出的可证伪定量目标与筛法熵罚诊断。
- [模 5 双通道抵消与牛顿幂和极稀疏族（PR #7）](paper/mod5-entropy/)：模 5 最小非平凡轨道抵消与 $X^{o(1)}$ 牛顿幂和碰撞界研究稿。
- [生成几何、信息与邻域传播（PR #8）](discussions/2026-12-27-generation-geometry-information/)：素数坐标扩维代价、反射奇投影–Bhattacharyya 恒等式、素数平方邻域与异常传播边界。
- [从格林猜想到证明复杂度（PR #10）](discussions/2026-12-27-grimm-proof-complexity/)：格林对偶、解码熵夹逼、加乘度量扭曲、Shepherdson `IOpen` 校准、奇偶切换停机族与跨空间证明长度传递。

> 正文中引用的近期预印本均已对照 arXiv 原文核实并明确标示预印本身份；`discussions/` 中 part 1 提及的其余未核实预印本未被采用。

---

## English

### Overview

This repository collects the paper, Lean 4 formal proofs, reproducible numerical/plotting scripts, and raw discussion archive produced collaboratively by Allen (林懿伦) and multiple large language models (Claude, ChatGPT, DeepSeek, GLM-5.4, Kimi, Gemini, and the Doubao［豆包］mobile app) with the assistance of [mobe](https://github.com/Hyprial/mobe/).

**This work does not claim an unconditional proof of the binary Goldbach conjecture.** Instead, it pursues three tightly connected goals:
1. **Conditional deduction & minimal equivalence core**: We formulate a one-way *local–global residual entropy postulate* stating that, modulo small primes $W = \prod_{p \le w} p$, the normalized conditional mutual information between $[n \text{ prime}]$ and $[N - n \text{ prime}]$ vanishes as even $N \to \infty$. This gives representations for sufficiently large even integers and, with Lemma K, the binary Hardy–Littlewood asymptotic. Proposition E characterizes a representation by two distinct primes. Ordinary Goldbach representations also allow $p+p$.
2. **A 4D relaxation coordinate system**: Placing the postulate at the origin, we organize classical analytic number theory results—ternary Goldbach / circle method, Chen's $1 + 2$, Bombieri–Vinogradov, GRH, and function-field theorems—along four relaxation axes, delimiting obstacle boundaries with explicit counterexamples (sparse deletion sets, $t^2 + t$ in $\mathbb{F}_2[t]$, and Selberg parity weights).
3. **General coupling postulate tree & human–AI synergy**: We generalize the mirror configuration to arbitrary $k$-tuple configurations (Theorem A\*), embedding Goldbach, twin primes, $k$-tuples, and Bateman–Horn into a unified $\Pi_3$ postulate tree and clarifying the $\Pi_1$ independence trap—while exploring a human–AI research workflow where humans propose new coordinate perspectives and AI bridges both *number* (Lean 4 and numerical checks) and *shape* (spatial intuition and visual maps).

### Paper & Non-Specialist Guide

- **[PDF Paper](paper/extremely-stupid-proof.pdf)** (49 pages; bilingual abstracts, MSC 2020 `11P32, 94A17, 11N36, 03F30`, booktabs tables, numbered equations, 8 vector figures, independently paginated Postscript and Appendices A–I, and 87 verified references; written in Chinese with an English abstract and bilingual title/subtitle; the unified framework combining covering-tower projection, reflection involution, and KL/Rényi residual divergence is abbreviated as **Residual Entropy Geometry** / *剩余熵几何*).
  - **Recommended entry point for non-specialists**: Start with **Appendix G (pp. 36–38)** for a plain-language TL;DR and conceptual glossary covering 15 core mathematical terms. For the three-step model-theoretic independence roadmap, generalized stepping / infinite-dimensional prime coordinate picture, and the density-zero vs. empty-set trichotomy, see **Appendix H (pp. 39–41)**. For **Appendix I (pp. 42–47)** (*Potential of the Residual Entropy Geometry Framework*), synthesizing PRs #6–#8 and #10 together with generalized multi-orbit Siegel-zero double cancellation, unconditional full-entropy convergence on sparse quadratic families ($N = 2m^2$ and prime-square neighborhoods $N_0 + 2p^2$), and Grimm-conjecture duality with cross-space proof-complexity transfer (I.6), see pp. 42–47.
- **[Main Typst Source](paper/extremely-stupid-proof.typ)** (using the self-contained template [paper/academic-template.typ](paper/academic-template.typ))
- Build command (requires Noto Serif CJK SC and Noto Sans CJK SC fonts):
  ```bash
  typst compile paper/extremely-stupid-proof.typ paper/extremely-stupid-proof.pdf
  ```

### Lean 4 Formal Verification

See [lean/README.md](lean/README.md) (**Lean 4.37.1 + Mathlib v4.37.1**; `lake build` succeeds with **no `sorry` and no custom axioms**—all 47 audited theorems in `Check.lean` depend only on `[propext, Classical.choice, Quot.sound]`):

- `lean/GoldbachEntropy/Basic.lean`: Core inequalities, Theorem A, Corollaries A′/A″, Theorem B (conditional on Lemma K), and the cellwise $\chi^2$ bound of Proposition C.
- `lean/GoldbachEntropy/Slim.lean`: Proposition E (three-step minimization, the $N = 10$ strict-weakening witness, and equivalence of the minimal core to a representation by distinct primes).
- `lean/GoldbachEntropy/General.lean`: Theorem A\* for arbitrary $k$-tuple configurations (two-cell DPI, relative-entropy lower bound, existence, asymptotic stability) and the cellwise $2 \times 2$ KL chain decomposition.
- `lean/GoldbachEntropy/Decomp.lean`: Proposition C′ (elementary calculus-free finite Pinsker inequality, exact decomposition $\hat{I} = \psi(s) + J + U$, remainder bound, and asymptotic binary converse).
- `lean/GoldbachEntropy/MultiOrbit.lean`: Appendix I.1–I.5 (14 core theorems: CRT unit-slice factorization, reflection phase and quadratic-character invariance, zero-mean double/triple cancellation, ideal-vs-empirical KL bridge, mod-5 and multi-orbit sandwiches, elementary Hölder–Rényi collision-entropy transfer, no-carry base-$b$ digit uniqueness, reflection odd-projection–Bhattacharyya identity, prime-coordinate expansion KL, and anomaly-propagation contradiction).
- `lean/GoldbachEntropy/Grimm.lean`: Appendix I.6 (7 core theorems: 3-term Grimm $D_3$ on $\mathbb{N}$, calculus-free conditional decoding-entropy sandwich, discrete zero-deficiency threshold, cross-space label-map defect transfer bound, no linear bound on $d_+$ by $d_\times$, full even coverage when `h = none`, and exact missing set `{4h − 2, 4h}` for the parity-switching halting family).

```bash
cd lean
lake exe cache get   # optional: fetch prebuilt Mathlib cache
lake build
```

### Reproducible Scripts & Figures

- `python3 paper/check_kl_converse.py` (standard library) checks the three-variable example in §6.3. The marginals and triple count are exact, yet the normalized divergence can approach $1/2$ even as all relative cell errors vanish.
- `python3 paper/check_multiorbit.py` (standard library) verifies Appendix I.1–I.5's $W \mid N$ double/triple cancellation (14,896 checks), arbitrary-even $1 \times 1$ constancy and grouped singular-series identities (37,680 + 150 checks), three-representation identity and truncated singular-series lower bound, base-$hp$ Newton power-sum no-carry collision probabilities, and sparse quadratic family diagnostics ($N = 2m^2$ and $10^6 + 2p^2$).
- `python3 discussions/2026-12-27-grimm-proof-complexity/check.py` (standard library) verifies Appendix I.6's Grimm matching deficiency, decoding-entropy sandwich, relabeling loss bounds, and parity-switching halting-family missing sets.
- `paper/compute_info.py` (uses `numpy` if available, with automatic pure-Python stdlib fallback): Computes normalized residual information $\hat{I}_w(N)$ and its exact Proposition C′ decomposition ($\psi(s), J, U$); `--diagnose` runs the multi-modulus decomposition at $N = 10^6$ calibrated against a reflection-symmetric margin-preserving random permutation baseline.
  ```bash
  python3 paper/compute_info.py 1000000 1000002 10000000 30030000
  python3 paper/compute_info.py --diagnose
  ```
- `paper/ulam_check.py` (Python standard library only): Checks Hardy–Littlewood Conjecture F for three quadratic polynomials up to $n \le 10^6$.
  ```bash
  python3 paper/ulam_check.py
  ```
- `paper/figures/`: 8 SVG diagrams and generator script `make_figures.py`.

### Discussion Archive, Research Notes & Citation Note

- [2026-12-26 part 1 (original dialogue)](discussions/2026-12-26-part1-原始对话.txt): Initial framing around generalized structures and closing bridges.
- [2026-12-26 part 2 (continued discussion)](discussions/2026-12-26-part2-继续讨论.md): Parity barrier, GRH, adeles, circle covering towers & solenoids, $\mathbb{F}_2[t]$ contrast, entropy & contact surfaces.
- [2026-12-26 summary (synthesis)](discussions/2026-12-26-summary-收敛.md): Local–global principle, property list $P$, residue-channel zipper anti-correlation, pure-sieve/GRH parity boundary, three-step minimization, and four relaxation axes.
- [Five arithmetic correlation targets (PR #6)](paper/entropy-correlation-targets.md): Falsifiable quantitative targets and sieve entropy-penalty diagnostics.
- [Mod-5 two-channel cancellation & Newton power-sum sparse family (PR #7)](paper/mod5-entropy/): Minimal nontrivial orbit cancellation mod 5 and $X^{o(1)}$ Newton power-sum collision bounds.
- [Generation geometry, information & neighborhood propagation (PR #8)](discussions/2026-12-27-generation-geometry-information/): Prime-coordinate expansion cost, reflection odd-projection–Bhattacharyya identity, prime-square neighborhoods, and anomaly-propagation barrier.
- [From Grimm's conjecture to proof complexity (PR #10)](discussions/2026-12-27-grimm-proof-complexity/): Grimm duality, decoding-entropy sandwich, additive–multiplicative metric distortion, Shepherdson `IOpen` calibration, parity-switching halting family, and cross-space proof-length transfer.

> All recent preprints cited in the paper have been verified against arXiv and explicitly labeled as preprints; other unverified preprints mentioned in `part 1` were excluded.
