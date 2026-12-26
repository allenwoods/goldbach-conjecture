import GoldbachEntropy.Basic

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
