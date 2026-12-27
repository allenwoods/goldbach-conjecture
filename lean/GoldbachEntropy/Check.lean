import GoldbachEntropy.Basic
import GoldbachEntropy.Slim
import GoldbachEntropy.General
import GoldbachEntropy.Decomp

/-! 打印主要定理依赖的公理。期望只出现 Lean/Mathlib 的标准公理
    `propext`、`Classical.choice`、`Quot.sound`，没有 `sorryAx`，也没有自定义 axiom。 -/

#print axioms GoldbachEntropy.lower_bound_psi
#print axioms GoldbachEntropy.no_contact
#print axioms GoldbachEntropy.D2_le_chi2
#print axioms GoldbachEntropy.theoremA
#print axioms GoldbachEntropy.goldbach_eventually
#print axioms GoldbachEntropy.goldbach_of_effective
#print axioms GoldbachEntropy.ratio_of_entropy
#print axioms GoldbachEntropy.theoremB

-- 三刀瘦身法（Slim.lean）
#print axioms GoldbachEntropy.ihatMinus_le_ihat
#print axioms GoldbachEntropy.theoremA_slim1
#print axioms GoldbachEntropy.witness_N10
#print axioms GoldbachEntropy.K_N_one_pos
#print axioms GoldbachEntropy.theoremA_slim2
#print axioms GoldbachEntropy.unconditioned_headroom
#print axioms GoldbachEntropy.slim_hierarchy
#print axioms GoldbachEntropy.minimal_core_iff_goldbach

-- 一般构型与加乘耦合公设族（General.lean）
#print axioms GoldbachEntropy.dBin_le_klDiv
#print axioms GoldbachEntropy.ihat_gen_ge_psi
#print axioms GoldbachEntropy.ratio_tendsto_one_gen
#print axioms GoldbachEntropy.theoremA_star_psi
#print axioms GoldbachEntropy.theoremA_star
#print axioms GoldbachEntropy.kl_chain_decomp_2x2

-- 命题 C′ 精确分解、有限 Pinsker 不等式与二元充要条件（Decomp.lean）
#print axioms GoldbachEntropy.pinsker_finset
#print axioms GoldbachEntropy.ihat_eq_psi_add_J_add_U
#print axioms GoldbachEntropy.Uval_le_six_pinsker
#print axioms GoldbachEntropy.ihat_tendsto_zero_iff
