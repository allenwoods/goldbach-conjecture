# Lean 4 形式化：熵公设 ⇒ 哥德巴赫

论文《An Extremely Stupid Conditional Proof of the Goldbach Conjecture with Large Language Models》（《一个借助多个大语言模型完成的、极其愚蠢的哥德巴赫猜想条件证明》）核心证明的 Lean 4 形式化。

- Lean 4.37.1，Mathlib v4.37.1（见 `lean-toolchain`、`lakefile.toml`、`lake-manifest.json`）。
- 构建：`lake exe cache get`（可选，下载 Mathlib 预编译缓存）然后 `lake build`。
- 结果：`lake build` 通过，**没有 sorry，没有自定义 axiom**。`GoldbachEntropy/Check.lean` 打印的主要定理只依赖 Lean 的三条标准公理 `propext`、`Classical.choice`、`Quot.sound`。

## 已检查的内容（`GoldbachEntropy/Basic.lean`）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `lower_bound_c` | 附录 A.3 | 对一切 c > 0，R·log c + K − c·K ≤ I |
| `lower_bound_psi`、`ihat_ge_psi` | 定理 A 的不等式 | K·ψ(R/K) ≤ I，即 Î ≥ ψ(R/K) |
| `no_contact` | 定理 A | 没有接触点时 I ≥ K |
| `theoremA` | 定理 A（4.1 节） | K > 0 且 Î < 1 ⇒ N = p + q，p、q 是与 N 互素的素数（定性存在性；逆函数定量下界未展开） |
| `EntropyPostulate`、`WeakEntropyPostulate` | 公设 1（3.2 节） | 熵公设作为 Lean 命题，只作为假设使用 |
| `goldbach_eventually` | 推论 A′（4.1 节） | 熵公设 ⇒ 足够大的偶数都是两素数之和 |
| `goldbach_of_effective` | 推论 A″（4.1 节） | 有效熵公设 + 计算验证（作为前提）⇒ 完整的哥德巴赫猜想 |
| `ratio_of_entropy` | 定理 B 第一步（4.2 节） | 熵公设 ⇒ R/K → 1 |
| `R_mul_card` | 定义 3.2（3.1 节） | R·φ(N) = r*(N) |
| `theoremB` | 定理 B（4.2 节） | 熵公设 + 引理 K（作为前提）⇒ r*(N) ~ S(N)·N/(log N)² |
| `D2_le_chi2` | 命题 C 上界（4.3 节） | 0 < p, q < 1 时每一片的相对熵 ≤ χ² 表达式（单片形式） |

## 已检查的公设削弱（`GoldbachEntropy/Slim.lean`，命题 E）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `ihatMinus_le_ihat` | 4.4 节 / 附录 A.10 | 单侧版本 `Î⁻_W(N) ≤ Î_W(N)`（不强于原双侧互信息） |
| `theoremA_slim1` | 4.4 节 / 附录 A.10 | `W > 0`、`K > 0` 且 `Î⁻_W(N) < 1` ⇒ `N = p + q`（互素素数对） |
| `witness_N10` | 4.4 节 / 附录 A.10 | `Î₁⁻(10) = 0 < 1 < Î₁(10)`（真实素数上的严格削弱见证） |
| `K_N_one_pos` | 4.4 节 / 附录 A.10 | 对一切 `N ≥ 3`，不按余数分片（`w = 1`）时 `0 < K₁(N)` 自动成立 |
| `theoremA_slim2` | 4.4 节 / 附录 A.10 | `N ≥ 3` 且 `Î₁⁻(N) < 1` ⇒ `N = p + q`（无需 `K > 0` 前提与 Siegel–Walfisz） |
| `unconditioned_headroom` | 4.4 节 / 附录 A.10 | `33/50 ≤ a/b ≤ 1` 且 `0 < b ≤ 1/10` 时，`dMinus a b / b < 1/7` |
| `slim_hierarchy` | 4.4 节 / 附录 A.10 | `Î₁ < 1 ⇒ Î₁⁻ < 1 ⇒ ψ⁻(R/K₁) < 1` |
| `minimal_core_iff_goldbach` | 4.4 节 / 附录 A.10 | `ψ⁻(R/K₁) < 1 ↔ ∃ 互素素数 p + q = N`（等价于存在两个不同素数的表示，普通表示还允许 p = q） |

## 已检查的一般构型与耦合公设族（`GoldbachEntropy/General.lean`，定理 A\*）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `dBin_le_klDiv` | 附录 A.11 | 有限空间上两格合并的数据处理不等式 `d(P(E) ‖ Q(E)) ≤ D(P ‖ Q)` |
| `ihat_gen_ge_psi` | 附录 A.11 | 一般分片与参考分布下 `K > 0 ⇒ ψ(R/K) ≤ Î` |
| `ratio_tendsto_one_gen` | 6.2 节 / 附录 A.11 | 一般构型上的稳定性：`K_m > 0` 且 `Î_m → 0 ⇒ R_m/K_m → 1` |
| `theoremA_star_psi` | 定理 A\*（6.2 节 / 附录 A.11） | 任意 k 分量构型 `L`、有限样本集 `S` 与正边缘独立参考模型 `Q` 下 `ψ(R_cfg/K_cfg) ≤ Î_cfg` |
| `theoremA_star` | 定理 A\*（6.2 节 / 附录 A.11） | `W > 0`、`K_cfg > 0` 且 `Î_cfg < 1 ⇒ ∃ n ∈ S, ∀ i, (L i n).Prime` |
| `kl_chain_decomp_2x2` | 6.2 节式 (22) | 单片 2×2 链式分解 `D(P_{ξη} ‖ Q_ξ ⊗ Q_η) = I(ξ; η) + D(P_ξ ‖ Q_ξ) + D(P_η ‖ Q_η)` |

## 已检查的精确分解与二元逆向充要条件（`GoldbachEntropy/Decomp.lean`，命题 C′）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `pinsker_finset` | 4.3 节 / 附录 A.6 | 初等（无微积分）有限离散分布 Pinsker 不等式 `(∑ |ν_t − μ_t|)² ≤ 2 · D(ν ‖ μ)` |
| `ihat_eq_psi_add_J_add_U` | 命题 C′（4.3 节） | 精确分解 `Î = ψ(R/K) + (R/K) · D(ν ‖ μ) + U` |
| `Uval_le_six_pinsker` | 命题 C′（4.3 节） | 当各片边际 `p_t, q_t ≤ 1/2` 时，`0 ≤ U ≤ 6(|R/K − 1| + √(2 D(ν ‖ μ)))` |
| `ihat_tendsto_zero_iff` | 命题 C′（4.3 节） | 二元渐近充要条件：`Î → 0 ↔ R/K → 1 ∧ D(ν ‖ μ) → 0` |

## 已检查的多轨道双抵消、碰撞熵转移与三重表出（`GoldbachEntropy/MultiOrbit.lean`，附录 I）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `addPhase_mul_reflect` | 附录 I.3 | 反射配对 `t + t' ≡ N (mod W)` 下加性相位乘积与轨道 `t` 无关 |
| `crt_unit_slice_sum` | 附录 I.3 | CRT 单位群切片分解（`gcd(W, d) = 1` 且 `gcd(t, W) = 1`） |
| `realChar_mul_reflect` | 附录 I.3 | `W ∣ N` 时实二次特征反射乘积恒等于 `ψ(-1)` |
| `multiOrbit_double_cancel` | 定理 I.1 | 零均值对比下 `1×1` 主项与 `β×β` Siegel 平方项精确双抵消 |
| `multiOrbit_triple_cancel` | 定理 I.1 | `εψ = -1` 或 `ψ` 常数时 `1×1`、`1×β`、`β×β` 三项全抵消 |
| `kl_ideal_empirical_bridge` | 附录 I.2 | 理想均匀参照与经验边际参照间的 KL 桥接界 `≤ δ` |
| `multiOrbit_J_sandwich` | 附录 I.2 | 多轨道均匀参照分布熵的非负性与 `χ²` 上界 |
| `mod5_J_sandwich` | 附录 I.2 | 模 5 双通道 Pinsker–`χ²` 夹逼 `Δ²/(2MT) ≤ J₅ ≤ Δ²/(MT) ≤ \|Δ\|/M` |
| `holder_renyi_transfer` | 定理 I.1 | 初等 Chebyshev 归纳的 `k` 阶（`k = 2h`）Hölder–Rényi 碰撞熵转移界 |
| `baseEval_eq_iff` | 附录 I.3 | 无进位 `b` 进制数字表示唯一性 |
| `noCarry_digit_sums_eq` | 附录 I.3 | `h(p−1) < b` 时多组数字和相等蕴含逐位数字和相等 |
| `reflection_bhattacharyya_id` | 附录 I.1 | 反射奇投影与 Bhattacharyya / 半阶 Rényi 重叠精确恒等式 |
| `primeCoord_expansion_kl` | 附录 I.1 | 素数坐标扩维相对熵代价 `D(P_{k,s} ‖ P_{k+1,s}) = −log(1 − q)` |
| `anomaly_propagation_contradiction` | 附录 I.5 | 邻域平均反三角不等式与 Markov 异常传播矛盾 |

## 已检查的格林对偶、缺额转移与奇偶切换停机族（`GoldbachEntropy/Grimm.lean`，附录 I.6）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `grimm_three_consecutive` | 附录 I.6 | 标准自然数上三项格林句 `D₃`（对照 Shepherdson `IOpen` 模型中的失败） |
| `grimm_fiber_entropy_sandwich` | 命题 I.3 | 条件解码熵双侧夹逼 `2d / |X| ≤ H₂(U \| f(U)) ≤ (d + 1) log₂(d + 1) / |X|` |
| `grimm_zero_deficiency_of_entropy_lt` | 命题 I.3 | 离散跳变阈值：`H₂(U \| f(U)) < 2 / |X|` ⇒ 亏空归零且赋值单射 |
| `deficiency_transfer_bound` | 命题 I.3 | 跨空间标签变换匹配损耗界 `|M_A| ≤ |M_B| + s + t` |
| `no_linear_bound_add_by_mul` | 附录 I.6 | `d_+(1, p) = p − 1` 与 `d_×(1, p) = 1` 无线性互控上界 |
| `halting_sumset_all_even_of_none` | 附录 I.6 | 未停机情形（`h = none`）下 `A_e + A_e` 覆盖全部偶数 `≥ 4` |
| `halting_sumset_exact_missing` | 附录 I.6 | 停机情形（`h = some h₀`）下 `A_e + A_e` 精确遗漏 `{4h₀ − 2, 4h₀}` |

## 作为前提写出、没有在 Lean 中检查的

- **引理 K**（附录 A.4）：预测接触率的渐近公式，证明需要 Siegel–Walfisz 定理，Mathlib 中没有。`theoremB` 把它作为假设 `hLemmaK`。
- **Siegel / Siegel–Walfisz 定理与 Vaughan 次弧指数和界**（附录 I.3–I.4）：定理 I.1 与命题 I.2 的解析输入在 `MultiOrbit.lean` 中未予形式化；`MultiOrbit.lean` 机器核验的是其代数、CRT、谐波插值、KL 桥接、碰撞熵转移与传播矛盾核心。
- **4×10¹⁸ 以内的计算验证**（Oliveira e Silva、Herzog、Pardi 2014）：`goldbach_of_effective` 把它作为假设 `hverified`。

## 没有形式化的

命题 D（HL-AP ⇒ 熵公设）、命题 F（依赖 Salmensuu 定理 1.4 与 Siegel–Walfisz 定理的几乎所有偶数无条件熵渐近）、稀疏删除集合（附录 A.8）、Î(N) < 1 的可判定性（附录 A.9）、附录 I 的解析主/次弧积分与数值表、Ramachandra–Shorey–Tijdeman 定理（附录 I.6）与 Cook–Reckhow 形式系统下的有限截断证明长度跨空间转换界。

## 与论文定义的细微差别

- `Ω N` 取 0 ≤ n < N 且 gcd(N, n) = 1；N ≥ 2 时与论文的 1 ≤ n ≤ N − 1 相同，元素个数就是欧拉函数 φ(N)。
- 论文约定 K = 0 时 Î = +∞；Lean 里除以 0 得 0，所以公设中显式要求 K > 0。
- 对数用 Mathlib 的 `Real.log`，约定 log 0 = 0，和论文中 0·ln 0 = 0 的约定一致。
