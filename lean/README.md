# Lean 4 形式化：熵公设 ⇒ 哥德巴赫

论文《An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs》核心证明的 Lean 4 形式化。

- Lean 4.37.1，Mathlib v4.37.1（见 `lean-toolchain`、`lakefile.toml`、`lake-manifest.json`）。
- 构建：`lake exe cache get`（可选，下载 Mathlib 预编译缓存）然后 `lake build`。
- 结果：`lake build` 通过，**没有 sorry，没有自定义 axiom**。`GoldbachEntropy/Check.lean` 打印的主要定理只依赖 Lean 的三条标准公理 `propext`、`Classical.choice`、`Quot.sound`。

## 已检查的内容（`GoldbachEntropy/Basic.lean`）

| Lean 名称 | 论文中的位置 | 内容 |
|---|---|---|
| `lower_bound_c` | 附录 A.3 | 对一切 c > 0，R·log c + K − c·K ≤ I |
| `lower_bound_psi`、`ihat_ge_psi` | 定理 A 的不等式 | K·ψ(R/K) ≤ I，即 Î ≥ ψ(R/K) |
| `no_contact` | 定理 A | 没有接触点时 I ≥ K |
| `theoremA` | 定理 A | K > 0 且 Î < 1 ⇒ N = p + q，p、q 是与 N 互素的素数（定性存在性；6.2 节的逆函数定量下界未展开） |
| `EntropyPostulate`、`WeakEntropyPostulate` | 5.2 节 | 熵公设作为 Lean 命题，只作为假设使用 |
| `goldbach_eventually` | 推论 A′ | 熵公设 ⇒ 足够大的偶数都是两素数之和 |
| `goldbach_of_effective` | 推论 A″ | 有效熵公设 + 计算验证（作为前提）⇒ 完整的哥德巴赫猜想 |
| `ratio_of_entropy` | 定理 B 第一步 | 熵公设 ⇒ R/K → 1 |
| `R_mul_card` | 5.2 节 | R·φ(N) = r*(N) |
| `theoremB` | 定理 B | 熵公设 + 引理 K（作为前提）⇒ r*(N) ~ S(N)·N/(log N)² |
| `D2_le_chi2` | 命题 C 上界 | 0 < p, q < 1 时每一片的相对熵 ≤ χ² 表达式（单片形式） |

## 作为前提写出、没有在 Lean 中检查的

- **引理 K**（附录 A.4）：预测接触率的渐近公式，证明需要 Siegel–Walfisz 定理，Mathlib 中没有。`theoremB` 把它作为假设 `hLemmaK`。
- **4×10¹⁸ 以内的计算验证**（Oliveira e Silva、Herzog、Pardi 2014）：`goldbach_of_effective` 把它作为假设 `hverified`。

## 没有形式化的

命题 D（HL-AP ⇒ 熵公设）、稀疏删除集合（附录 A.8）、Î(N) < 1 的可判定性（附录 A.9）、数值表。

## 与论文定义的细微差别

- `Ω N` 取 0 ≤ n < N 且 gcd(N, n) = 1；N ≥ 2 时与论文的 1 ≤ n ≤ N − 1 相同，元素个数就是欧拉函数 φ(N)。
- 论文约定 K = 0 时 Î = +∞；Lean 里除以 0 得 0，所以公设中显式要求 K > 0。
- 对数用 Mathlib 的 `Real.log`，约定 log 0 = 0，和论文中 0·ln 0 = 0 的约定一致。
