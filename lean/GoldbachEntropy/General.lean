/-
  一般构型与加乘耦合公设族（定理 A*）的 Lean 4 形式化验证

  本文件检查论文第 6.2 节与附录 A.11 的内容：
  * 离散相对熵 `klDiv`、事件概率 `eventProb` 与两格合并的数据处理不等式 `dBin_le_klDiv`；
  * 抽象分片一般形式：`lower_bound_c_gen`、`ihat_gen_ge_psi`、`contact_of_ihat_gen_lt_one`、
    以及渐近推论 `ratio_tendsto_one_gen`（Î → 0 ⇒ R/K → 1）；
  * 具体 k 分量算术构型 `L : Fin k → ℕ → ℕ` 上的 `theoremA_star_psi` 与 `theoremA_star`：
    在任意非空有限样本集 S、分辨率 W > 0 与正边缘独立参考模型 Q 下，
    K_cfg > 0 且 Î_cfg < 1 ⇒ 存在 n ∈ S 使得所有 L_i(n) 都是素数；
  * 2×2 相对熵链式分解 `kl_chain_decomp_2x2`：
    D(P_{ξη} ‖ Q_ξ ⊗ Q_η) = I(ξ; η) + D(P_ξ ‖ Q_ξ) + D(P_η ‖ Q_η)。

  本文件不含 sorry，也不引入自定义 axiom。
-/
import GoldbachEntropy.Basic
import GoldbachEntropy.Slim

open Real Finset Filter Topology

noncomputable section

namespace GoldbachEntropy

/-! ## 第一部分：离散相对熵与两格数据处理不等式 -/

/-- 有限样本空间上的离散概率分布。 -/
structure ProbDist {α : Type*} [Fintype α] (P : α → ℝ) : Prop where
  nonneg : ∀ x, 0 ≤ P x
  sum_one : ∑ x : α, P x = 1

/-- 离散相对熵 D(P ‖ Q) = Σ_x P(x)·log(P(x)/Q(x))。 -/
def klDiv {α : Type*} [Fintype α] (P Q : α → ℝ) : ℝ :=
  ∑ x : α, klTerm (P x) (Q x)

/-- 事件 E 在分布 P 下的概率。 -/
def eventProb {α : Type*} [Fintype α] (P : α → ℝ) (E : α → Prop) [DecidablePred E] : ℝ :=
  ∑ x ∈ Finset.univ.filter E, P x

lemma eventProb_nonneg {α : Type*} [Fintype α] {P : α → ℝ} (hP : ProbDist P)
    (E : α → Prop) [DecidablePred E] : 0 ≤ eventProb P E :=
  Finset.sum_nonneg fun x _ => hP.nonneg x

lemma eventProb_compl {α : Type*} [Fintype α] {P : α → ℝ} (hP : ProbDist P)
    (E : α → Prop) [DecidablePred E] :
    (∑ x ∈ Finset.univ.filter (fun x => ¬ E x), P x) = 1 - eventProb P E := by
  have h := Finset.sum_filter_add_sum_filter_not (s := (Finset.univ : Finset α)) E P
  unfold eventProb
  linarith [hP.sum_one]

lemma eventProb_le_one {α : Type*} [Fintype α] {P : α → ℝ} (hP : ProbDist P)
    (E : α → Prop) [DecidablePred E] : eventProb P E ≤ 1 := by
  have hc : 0 ≤ ∑ x ∈ Finset.univ.filter (fun x => ¬ E x), P x :=
    Finset.sum_nonneg fun x _ => hP.nonneg x
  linarith [eventProb_compl hP E]

/-- 辅助：对任意子集 s，若绝对连续且非负，则合并后的单格贡献不超过子集内相对熵之和。 -/
private lemma klTerm_sum_le {α : Type*} (s : Finset α) (P Q : α → ℝ)
    (hP : ∀ x ∈ s, 0 ≤ P x) (hQ : ∀ x ∈ s, 0 ≤ Q x)
    (habs : ∀ x ∈ s, Q x = 0 → P x = 0) :
    klTerm (∑ x ∈ s, P x) (∑ x ∈ s, Q x) ≤ ∑ x ∈ s, klTerm (P x) (Q x) := by
  set a := ∑ x ∈ s, P x
  set b := ∑ x ∈ s, Q x
  have ha0 : 0 ≤ a := Finset.sum_nonneg hP
  have hb0 : 0 ≤ b := Finset.sum_nonneg hQ
  rcases ha0.eq_or_lt with ha_eq | ha_pos
  · have hPzero : ∀ x ∈ s, P x = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg hP).mp ha_eq.symm
    have hsum0 : (∑ x ∈ s, klTerm (P x) (Q x)) = 0 :=
      Finset.sum_eq_zero fun x hx => by simp [klTerm, hPzero x hx]
    rw [← ha_eq, hsum0]
    simp [klTerm]
  · have hb_pos : 0 < b := by
      rcases hb0.eq_or_lt with hb_eq | hb_lt
      · have hQzero : ∀ x ∈ s, Q x = 0 :=
          (Finset.sum_eq_zero_iff_of_nonneg hQ).mp hb_eq.symm
        have hPzero : ∀ x ∈ s, P x = 0 := fun x hx => habs x hx (hQzero x hx)
        have : a = 0 := Finset.sum_eq_zero hPzero
        linarith
      · exact hb_lt
    set c := a / b
    have hc : 0 < c := div_pos ha_pos hb_pos
    have hstep : ∀ x ∈ s, P x * log c + P x - c * Q x ≤ klTerm (P x) (Q x) :=
      fun x hx => key (P x) (Q x) c (hP x hx) (hQ x hx) (habs x hx) hc
    have hsum := Finset.sum_le_sum hstep
    have hlhs : (∑ x ∈ s, (P x * log c + P x - c * Q x)) = klTerm a b := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum]
      change a * log c + a - c * b = klTerm a b
      unfold klTerm
      have : c * b = a := by dsimp [c]; field_simp
      linarith
    linarith

/-- 两格合并的数据处理不等式：d(P(E) ‖ Q(E)) ≤ D(P ‖ Q)。 -/
theorem dBin_le_klDiv {α : Type*} [Fintype α] {P Q : α → ℝ}
    (hP : ProbDist P) (hQ : ProbDist Q) (habs : ∀ x, Q x = 0 → P x = 0)
    (E : α → Prop) [DecidablePred E] :
    dBin (eventProb P E) (eventProb Q E) ≤ klDiv P Q := by
  have h1 := klTerm_sum_le (Finset.univ.filter E) P Q
    (fun x _ => hP.nonneg x) (fun x _ => hQ.nonneg x) (fun x _ => habs x)
  have h2 := klTerm_sum_le (Finset.univ.filter (fun x => ¬ E x)) P Q
    (fun x _ => hP.nonneg x) (fun x _ => hQ.nonneg x) (fun x _ => habs x)
  rw [eventProb_compl hP E, eventProb_compl hQ E] at h2
  have hsplit := Finset.sum_filter_add_sum_filter_not (s := (Finset.univ : Finset α)) E
    (fun x => klTerm (P x) (Q x))
  unfold eventProb at h2
  unfold dBin klDiv eventProb
  linarith

/-- 单片线性下界：对一切 c > 0，P(E)·log c + Q(E) − c·Q(E) ≤ D(P ‖ Q)。 -/
lemma klDiv_lower_c {α : Type*} [Fintype α] {P Q : α → ℝ}
    (hP : ProbDist P) (hQ : ProbDist Q) (habs : ∀ x, Q x = 0 → P x = 0)
    (E : α → Prop) [DecidablePred E] {c : ℝ} (hc : 0 < c) :
    eventProb P E * log c + eventProb Q E - c * eventProb Q E ≤ klDiv P Q := by
  have hE : (∑ x ∈ Finset.univ.filter E, (P x * log c + P x - c * Q x))
      ≤ ∑ x ∈ Finset.univ.filter E, klTerm (P x) (Q x) :=
    Finset.sum_le_sum fun x _ => key (P x) (Q x) c (hP.nonneg x) (hQ.nonneg x) (habs x) hc
  have hEc : (∑ x ∈ Finset.univ.filter (fun x => ¬ E x), (P x - Q x))
      ≤ ∑ x ∈ Finset.univ.filter (fun x => ¬ E x), klTerm (P x) (Q x) :=
    Finset.sum_le_sum fun x _ => by
      have := key (P x) (Q x) 1 (hP.nonneg x) (hQ.nonneg x) (habs x) one_pos
      simp only [log_one, mul_zero, zero_add, one_mul] at this
      exact this
  have hE_eq : (∑ x ∈ Finset.univ.filter E, (P x * log c + P x - c * Q x))
      = eventProb P E * log c + eventProb P E - c * eventProb Q E := by
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum]
    rfl
  have hEc_eq : (∑ x ∈ Finset.univ.filter (fun x => ¬ E x), (P x - Q x))
      = eventProb Q E - eventProb P E := by
    rw [Finset.sum_sub_distrib, eventProb_compl hP E, eventProb_compl hQ E]
    ring
  have hsplit := Finset.sum_filter_add_sum_filter_not (s := (Finset.univ : Finset α)) E
    (fun x => klTerm (P x) (Q x))
  unfold klDiv
  linarith

/-! ## 第二部分：抽象分片下的一般定理 A* 与稳定性 -/

section AbstractGeneral

variable {ι α : Type*} [Fintype α] (s : Finset ι) (w : ι → ℝ)
  (P Q : ι → α → ℝ) (E : α → Prop) [DecidablePred E]

def I_gen : ℝ := ∑ t ∈ s, w t * klDiv (P t) (Q t)
def K_gen : ℝ := ∑ t ∈ s, w t * eventProb (Q t) E
def R_gen : ℝ := ∑ t ∈ s, w t * eventProb (P t) E
def Ihat_gen : ℝ := I_gen s w P Q / K_gen s w Q E

variable {s w P Q E}

lemma R_gen_nonneg (hw : ∀ t ∈ s, 0 ≤ w t) (hP : ∀ t ∈ s, w t ≠ 0 → ProbDist (P t)) :
    0 ≤ R_gen s w P E := by
  refine Finset.sum_nonneg fun t ht => ?_
  by_cases hwt : w t = 0
  · simp [hwt]
  · exact mul_nonneg (hw t ht) (eventProb_nonneg (hP t ht hwt) E)

lemma lower_bound_c_gen (hw : ∀ t ∈ s, 0 ≤ w t)
    (hP : ∀ t ∈ s, w t ≠ 0 → ProbDist (P t))
    (hQ : ∀ t ∈ s, w t ≠ 0 → ProbDist (Q t))
    (habs : ∀ t ∈ s, w t ≠ 0 → ∀ x, Q t x = 0 → P t x = 0)
    {c : ℝ} (hc : 0 < c) :
    R_gen s w P E * log c + K_gen s w Q E - c * K_gen s w Q E ≤ I_gen s w P Q := by
  have hterm : ∀ t ∈ s,
      w t * (eventProb (P t) E * log c + eventProb (Q t) E - c * eventProb (Q t) E)
      ≤ w t * klDiv (P t) (Q t) := by
    intro t ht
    by_cases hwt : w t = 0
    · simp [hwt]
    · exact mul_le_mul_of_nonneg_left
        (klDiv_lower_c (hP t ht hwt) (hQ t ht hwt) (habs t ht hwt) E hc) (hw t ht)
  calc R_gen s w P E * log c + K_gen s w Q E - c * K_gen s w Q E
      = ∑ t ∈ s, w t * (eventProb (P t) E * log c + eventProb (Q t) E - c * eventProb (Q t) E) := by
        unfold R_gen K_gen
        rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun t _ => by ring
    _ ≤ ∑ t ∈ s, w t * klDiv (P t) (Q t) := Finset.sum_le_sum hterm
    _ = I_gen s w P Q := rfl

/-- 一般定理 A* 的核心下界：K > 0 时，ψ(R/K) ≤ Î。 -/
theorem ihat_gen_ge_psi (hw : ∀ t ∈ s, 0 ≤ w t)
    (hP : ∀ t ∈ s, w t ≠ 0 → ProbDist (P t))
    (hQ : ∀ t ∈ s, w t ≠ 0 → ProbDist (Q t))
    (habs : ∀ t ∈ s, w t ≠ 0 → ∀ x, Q t x = 0 → P t x = 0)
    (hK : 0 < K_gen s w Q E) :
    ψ (R_gen s w P E / K_gen s w Q E) ≤ Ihat_gen s w P Q E := by
  have hR := R_gen_nonneg (E := E) hw hP
  unfold Ihat_gen
  rw [le_div_iff₀ hK, mul_comm]
  rcases hR.eq_or_lt with h0 | hRpos
  · rw [← h0]
    simp only [ψ, zero_div, zero_mul, sub_zero, zero_add, mul_one]
    by_contra hlt
    push Not at hlt
    have hc : 0 < (K_gen s w Q E - I_gen s w P Q) / (2 * K_gen s w Q E) := by
      apply div_pos <;> linarith
    have h1 := lower_bound_c_gen (E := E) hw hP hQ habs hc
    rw [← h0] at h1
    have e : (K_gen s w Q E - I_gen s w P Q) / (2 * K_gen s w Q E) * K_gen s w Q E
        = (K_gen s w Q E - I_gen s w P Q) / 2 := by field_simp
    simp only [zero_mul, zero_add] at h1
    nlinarith [h1, e]
  · have h1 := lower_bound_c_gen (E := E) hw hP hQ habs (div_pos hRpos hK)
    have heq : K_gen s w Q E * ψ (R_gen s w P E / K_gen s w Q E)
        = R_gen s w P E * log (R_gen s w P E / K_gen s w Q E) + K_gen s w Q E
          - R_gen s w P E / K_gen s w Q E * K_gen s w Q E := by
      unfold ψ; field_simp; ring
    linarith

/-- 一般形式：Î < 1 ⇒ R > 0。 -/
theorem contact_of_ihat_gen_lt_one (hw : ∀ t ∈ s, 0 ≤ w t)
    (hP : ∀ t ∈ s, w t ≠ 0 → ProbDist (P t))
    (hQ : ∀ t ∈ s, w t ≠ 0 → ProbDist (Q t))
    (habs : ∀ t ∈ s, w t ≠ 0 → ∀ x, Q t x = 0 → P t x = 0)
    (hK : 0 < K_gen s w Q E) (hI : Ihat_gen s w P Q E < 1) :
    0 < R_gen s w P E := by
  rcases (R_gen_nonneg (E := E) hw hP).eq_or_lt with h0 | hpos
  · have hge := ihat_gen_ge_psi (E := E) hw hP hQ habs hK
    rw [← h0, zero_div] at hge
    simp [ψ] at hge
    linarith
  · exact hpos

/-- 一般形式的稳定性：沿任意序列 m，若 K_m 最终为正且 Î_m → 0，则 R_m / K_m → 1。 -/
theorem ratio_tendsto_one_gen (s_seq : ℕ → Finset ι) (w_seq : ℕ → ι → ℝ)
    (P_seq Q_seq : ℕ → ι → α → ℝ)
    (hw : ∀ m, ∀ t ∈ s_seq m, 0 ≤ w_seq m t)
    (hP : ∀ m, ∀ t ∈ s_seq m, w_seq m t ≠ 0 → ProbDist (P_seq m t))
    (hQ : ∀ m, ∀ t ∈ s_seq m, w_seq m t ≠ 0 → ProbDist (Q_seq m t))
    (habs : ∀ m, ∀ t ∈ s_seq m, w_seq m t ≠ 0 → ∀ x, Q_seq m t x = 0 → P_seq m t x = 0)
    (hK : ∀ᶠ m in atTop, 0 < K_gen (s_seq m) (w_seq m) (Q_seq m) E)
    (hI : Tendsto (fun m => Ihat_gen (s_seq m) (w_seq m) (P_seq m) (Q_seq m) E) atTop (𝓝 0)) :
    Tendsto (fun m => R_gen (s_seq m) (w_seq m) (P_seq m) E / K_gen (s_seq m) (w_seq m) (Q_seq m) E)
      atTop (𝓝 1) :=
  ratio_tendsto_one
    (fun m => I_gen (s_seq m) (w_seq m) (P_seq m) (Q_seq m))
    (fun m => K_gen (s_seq m) (w_seq m) (Q_seq m) E)
    (fun m => R_gen (s_seq m) (w_seq m) (P_seq m) E)
    (fun m _ hc => lower_bound_c_gen (hw m) (hP m) (hQ m) (habs m) hc) hK hI

end AbstractGeneral

/-! ## 第三部分：具体 k 分量构型 L = (L₁, …, L_k) 上的定理 A* -/

/-- 按 n mod W 分片后的子集。 -/
def sliceS (S : Finset ℕ) (W t : ℕ) : Finset ℕ := S.filter (fun n => n % W = t)

/-- 分片权重 w(t) = |S_t| / |S|。 -/
def w_cfg (S : Finset ℕ) (W t : ℕ) : ℝ := ((sliceS S W t).card : ℝ) / (S.card : ℝ)

/-- k 分量素性示性向量 ( [L₁(n) 是素数], …, [L_k(n) 是素数] )。 -/
def primalityVec {k : ℕ} (L : Fin k → ℕ → ℕ) (n : ℕ) : Fin k → Bool :=
  fun i => decide ((L i n).Prime)

/-- 经验条件分布 P(ξ = x | n ≡ t mod W)。 -/
def P_cfg {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) (t : ℕ) (x : Fin k → Bool) : ℝ :=
  (((sliceS S W t).filter (fun n => primalityVec L n = x)).card : ℝ) / ((sliceS S W t).card : ℝ)

/-- 独立参考模型 Q(x | t) = ∏_i q_t(i)^{x_i} (1 − q_t(i))^{1 − x_i}。 -/
def Q_cfg {k : ℕ} (qRef : ℕ → Fin k → ℝ) (t : ℕ) (x : Fin k → Bool) : ℝ :=
  ∏ i : Fin k, if x i then qRef t i else 1 - qRef t i

/-- 事件“全部分量同时为素数”。 -/
def allTrueVec (k : ℕ) (x : Fin k → Bool) : Prop := ∀ i : Fin k, x i = true

instance (k : ℕ) : DecidablePred (allTrueVec k) := by
  intro x; unfold allTrueVec; infer_instance

def I_cfg {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) (qRef : ℕ → Fin k → ℝ) : ℝ :=
  I_gen (range W) (w_cfg S W) (P_cfg S W L) (Q_cfg qRef)

def K_cfg {k : ℕ} (S : Finset ℕ) (W : ℕ) (qRef : ℕ → Fin k → ℝ) : ℝ :=
  K_gen (range W) (w_cfg S W) (Q_cfg qRef) (allTrueVec k)

def R_cfg {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) : ℝ :=
  R_gen (range W) (w_cfg S W) (P_cfg S W L) (allTrueVec k)

def Ihat_cfg {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) (qRef : ℕ → Fin k → ℝ) : ℝ :=
  Ihat_gen (range W) (w_cfg S W) (P_cfg S W L) (Q_cfg qRef) (allTrueVec k)

lemma w_cfg_nonneg (S : Finset ℕ) (W t : ℕ) : 0 ≤ w_cfg S W t := by
  unfold w_cfg; positivity

lemma Q_cfg_pos {k : ℕ} (qRef : ℕ → Fin k → ℝ)
    (hq : ∀ t i, 0 < qRef t i ∧ qRef t i < 1) (t : ℕ) (x : Fin k → Bool) :
    0 < Q_cfg qRef t x := by
  unfold Q_cfg
  refine Finset.prod_pos fun i _ => ?_
  have hi := hq t i
  cases x i <;> simp <;> linarith

lemma Q_cfg_probDist {k : ℕ} (qRef : ℕ → Fin k → ℝ)
    (hq : ∀ t i, 0 < qRef t i ∧ qRef t i < 1) (t : ℕ) :
    ProbDist (Q_cfg qRef t) := by
  refine ⟨fun x => (Q_cfg_pos qRef hq t x).le, ?_⟩
  unfold Q_cfg
  rw [← Fintype.prod_sum (fun (i : Fin k) (b : Bool) => if b then qRef t i else 1 - qRef t i)]
  apply Finset.prod_eq_one
  intro i _
  simp

lemma eventProb_Q_cfg {k : ℕ} (qRef : ℕ → Fin k → ℝ) (t : ℕ) :
    eventProb (Q_cfg qRef t) (allTrueVec k) = ∏ i : Fin k, qRef t i := by
  have hfilt : (Finset.univ.filter (allTrueVec k)) = {fun _ : Fin k => true} := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, allTrueVec,
      funext_iff]
  unfold eventProb Q_cfg
  rw [hfilt, Finset.sum_singleton]
  simp

lemma P_cfg_probDist {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) (t : ℕ)
    (hw : w_cfg S W t ≠ 0) :
    ProbDist (P_cfg S W L t) := by
  have hScard : (sliceS S W t).card ≠ 0 := by
    intro h0
    apply hw
    unfold w_cfg
    simp [h0]
  have hSpos : (0 : ℝ) < (sliceS S W t).card := by
    exact_mod_cast Nat.pos_of_ne_zero hScard
  refine ⟨fun x => by unfold P_cfg; positivity, ?_⟩
  unfold P_cfg
  simp_rw [div_eq_mul_inv]
  rw [← Finset.sum_mul]
  have hsum : (∑ x : Fin k → Bool,
      ((sliceS S W t).filter (fun n => primalityVec L n = x)).card) = (sliceS S W t).card :=
    (Finset.card_eq_sum_card_fiberwise (f := primalityVec L) (s := sliceS S W t)
      (t := Finset.univ) (fun _ _ => Finset.mem_univ _)).symm
  have hsumR : (∑ x : Fin k → Bool,
      (((sliceS S W t).filter (fun n => primalityVec L n = x)).card : ℝ))
      = ((sliceS S W t).card : ℝ) := by
    exact_mod_cast hsum
  rw [hsumR, mul_inv_cancel₀ hSpos.ne']

lemma R_cfg_mul_card {k : ℕ} (S : Finset ℕ) (W : ℕ) (L : Fin k → ℕ → ℕ) (hW : 0 < W) :
    R_cfg S W L * (S.card : ℝ) = ((S.filter (fun n => ∀ i : Fin k, (L i n).Prime)).card : ℝ) := by
  have hevent : ∀ t, eventProb (P_cfg S W L t) (allTrueVec k)
      = (((sliceS S W t).filter (fun n => ∀ i : Fin k, (L i n).Prime)).card : ℝ)
        / ((sliceS S W t).card : ℝ) := by
    intro t
    have hfilt : (Finset.univ.filter (allTrueVec k)) = {fun _ : Fin k => true} := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, allTrueVec,
        funext_iff]
    unfold eventProb P_cfg
    rw [hfilt, Finset.sum_singleton]
    have hset : (sliceS S W t).filter (fun n => primalityVec L n = fun _ => true)
        = (sliceS S W t).filter (fun n => ∀ i : Fin k, (L i n).Prime) := by
      ext n
      simp only [Finset.mem_filter, primalityVec, funext_iff, decide_eq_true_eq]
    rw [hset]
  have hterm : ∀ t, w_cfg S W t * eventProb (P_cfg S W L t) (allTrueVec k) * (S.card : ℝ)
      = (((sliceS S W t).filter (fun n => ∀ i : Fin k, (L i n).Prime)).card : ℝ) := by
    intro t
    rw [hevent t]
    unfold w_cfg
    set c := ((sliceS S W t).filter (fun n => ∀ i : Fin k, (L i n).Prime)).card
    have hsub : c ≤ (sliceS S W t).card := Finset.card_le_card (Finset.filter_subset _ _)
    have hsl : (sliceS S W t).card ≤ S.card := Finset.card_le_card (Finset.filter_subset _ _)
    rcases (Nat.zero_le (sliceS S W t).card).eq_or_lt with h0 | hpos
    · have hc0 : c = 0 := by omega
      rw [← h0, hc0]; simp
    · have hSpos : (0 : ℝ) < (sliceS S W t).card := by exact_mod_cast hpos
      have hcard_pos : (0 : ℝ) < S.card := by exact_mod_cast (lt_of_lt_of_le hpos hsl)
      field_simp
  have hsum : (S.filter (fun n => ∀ i : Fin k, (L i n).Prime)).card
      = ∑ t ∈ range W, ((sliceS S W t).filter (fun n => ∀ i : Fin k, (L i n).Prime)).card := by
    rw [Finset.card_eq_sum_card_fiberwise (f := fun n => n % W) (t := range W)]
    · apply Finset.sum_congr rfl
      intro t _
      simp only [sliceS, Finset.filter_filter]
      congr 1
      apply Finset.filter_congr
      intro n _
      exact and_comm
    · intro n _
      exact Finset.mem_range.mpr (Nat.mod_lt n hW)
  unfold R_cfg R_gen
  rw [Finset.sum_mul, hsum]
  push_cast
  exact Finset.sum_congr rfl fun t _ => hterm t

/-- 定理 A*（定量下界）：对任意构型 L = (L₁, …, L_k)、样本集 S、分辨率 W 与正边缘参考模型 Q，
    若 K_cfg > 0，则 Î_cfg ≥ ψ(R_cfg / K_cfg)。 -/
theorem theoremA_star_psi {k : ℕ} (L : Fin k → ℕ → ℕ) (S : Finset ℕ) (W : ℕ)
    (qRef : ℕ → Fin k → ℝ) (hq : ∀ t i, 0 < qRef t i ∧ qRef t i < 1)
    (hK : 0 < K_cfg S W qRef) :
    ψ (R_cfg S W L / K_cfg S W qRef) ≤ Ihat_cfg S W L qRef :=
  ihat_gen_ge_psi
    (fun t _ => w_cfg_nonneg S W t)
    (fun t _ hwt => P_cfg_probDist S W L t hwt)
    (fun t _ _ => Q_cfg_probDist qRef hq t)
    (fun t _ _ x h0 => absurd h0 (Q_cfg_pos qRef hq t x).ne')
    hK

/-- 定理 A*（存在性）：若 K_cfg > 0 且 Î_cfg < 1，则存在 n ∈ S 使得所有 L_i(n) 都是素数。 -/
theorem theoremA_star {k : ℕ} (L : Fin k → ℕ → ℕ) (S : Finset ℕ) (W : ℕ)
    (qRef : ℕ → Fin k → ℝ) (hW : 0 < W)
    (hq : ∀ t i, 0 < qRef t i ∧ qRef t i < 1)
    (hK : 0 < K_cfg S W qRef) (hI : Ihat_cfg S W L qRef < 1) :
    ∃ n ∈ S, ∀ i : Fin k, (L i n).Prime := by
  have hR : 0 < R_cfg S W L :=
    contact_of_ihat_gen_lt_one
      (fun t _ => w_cfg_nonneg S W t)
      (fun t _ hwt => P_cfg_probDist S W L t hwt)
      (fun t _ _ => Q_cfg_probDist qRef hq t)
      (fun t _ _ x h0 => absurd h0 (Q_cfg_pos qRef hq t x).ne')
      hK hI
  have hmul := R_cfg_mul_card S W L hW
  have hcard_pos : 0 < (S.filter (fun n => ∀ i : Fin k, (L i n).Prime)).card := by
    by_contra h0
    push Not at h0
    have hz : (S.filter (fun n => ∀ i : Fin k, (L i n).Prime)).card = 0 := Nat.eq_zero_of_le_zero h0
    rw [hz] at hmul
    simp only [Nat.cast_zero, mul_eq_zero] at hmul
    rcases hmul with hRz | hSz
    · linarith
    · have hSempty : S = ∅ := Finset.card_eq_zero.mp (by exact_mod_cast hSz)
      subst hSempty
      have hR0 : R_cfg ∅ W L = 0 := by
        unfold R_cfg R_gen w_cfg; simp
      linarith
  obtain ⟨n, hn⟩ := Finset.card_pos.mp hcard_pos
  exact ⟨n, (Finset.mem_filter.mp hn).1, (Finset.mem_filter.mp hn).2⟩

/-! ## 第四部分：2×2 相对熵链式分解（第 6.2 节） -/

/-- 2×2 分布相对于任意乘积参考分布 q₁ ⊗ q₂ 的相对熵。 -/
def D2_ref (p q a q₁ q₂ : ℝ) : ℝ :=
  klTerm a (q₁ * q₂) + klTerm (p - a) (q₁ * (1 - q₂))
    + klTerm (q - a) ((1 - q₁) * q₂) + klTerm (1 - p - q + a) ((1 - q₁) * (1 - q₂))

private lemma klTerm_factor {x u v u' v' : ℝ} (hx : 0 ≤ x)
    (hu : 0 < u) (hv : 0 < v) (hu' : 0 < u') (hv' : 0 < v') :
    klTerm x (u' * v') = klTerm x (u * v) + x * log (u / u') + x * log (v / v') := by
  unfold klTerm
  rcases hx.eq_or_lt with h0 | hx'
  · subst h0; simp
  · have harg : x / (u' * v') = (x / (u * v)) * ((u / u') * (v / v')) := by
      field_simp
    rw [harg, log_mul (by positivity) (by positivity), log_mul (by positivity) (by positivity)]
    ring

/-- 链式分解（单片形式，按分片权重加权即得第 6.2 节的条件形式）：
    D(P_{ξη} ‖ Q_ξ ⊗ Q_η) = I(ξ; η) + D(P_ξ ‖ Q_ξ) + D(P_η ‖ Q_η)。 -/
theorem kl_chain_decomp_2x2 {p q a q₁ q₂ : ℝ} (h : Adm p q a)
    (hp : 0 < p) (hp1 : p < 1) (hq : 0 < q) (hq1 : q < 1)
    (hq₁ : 0 < q₁) (hq₁1 : q₁ < 1) (hq₂ : 0 < q₂) (hq₂1 : q₂ < 1) :
    D2_ref p q a q₁ q₂ = D2 p q a + dBin p q₁ + dBin q q₂ := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have h1p : 0 < 1 - p := by linarith
  have h1q : 0 < 1 - q := by linarith
  have h1q₁ : 0 < 1 - q₁ := by linarith
  have h1q₂ : 0 < 1 - q₂ := by linarith
  have e1 := klTerm_factor ha0 hp hq hq₁ hq₂
  have e2 := klTerm_factor (by linarith : 0 ≤ p - a) hp h1q hq₁ h1q₂
  have e3 := klTerm_factor (by linarith : 0 ≤ q - a) h1p hq h1q₁ hq₂
  have e4 := klTerm_factor (by linarith : 0 ≤ 1 - p - q + a) h1p h1q h1q₁ h1q₂
  unfold D2_ref D2 dBin
  rw [e1, e2, e3, e4]
  unfold klTerm
  ring

end GoldbachEntropy
