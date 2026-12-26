/-
  An Extremely Stupid Proof of the Goldbach Conjecture under the Help of LLMs
  Lean 4 形式化（核心部分）

  本文件检查的内容：
  * 第一部分（纯实分析）：对任意有限个“片”，若每片是一个合法的 2×2 表，
    则剩余信息 I、预测接触 K、实际接触 R 满足
      对一切 c > 0：R·log c + K − c·K ≤ I，
    由此得到 K·ψ(R/K) ≤ I（论文定理 A 的不等式），以及 R = 0 ⇒ I ≥ K。
  * 第二部分（数论实例）：样本空间 Ω_N、按 n mod W 分片、Î_W(N)，
    定理 A：0 < K 且 Î < 1 ⇒ N 是两个与 N 互素的素数之和。
  * 熵公设（论文 5.2 节）作为 Lean 里的命题（Prop）出现，只作为假设使用，从不被证明。
  * 定理 B：熵公设 ⇒ R/K → 1；再加上“引理 K”作为显式假设，
    ⇒ r*(N) 与给定的 S(N)·N/(log N)² 渐近相等。引理 K 依赖 Siegel–Walfisz 定理，
    Mathlib 中没有，这里不检查，只作为定理的前提写出。
  * 命题 C 的上界（χ² 估计）：每一片 D ≤ (a − pq)² / (p(1−p)q(1−q))。

  本文件不含 sorry，也不引入新的 axiom。
-/
import GoldbachEntropy.Imports

open Real Finset Filter Topology

noncomputable section

namespace GoldbachEntropy

/-! ## 第一部分：纯实分析 -/

/-- 论文中的函数 ψ(x) = x log x − x + 1。 -/
def ψ (x : ℝ) : ℝ := x * log x - x + 1

/-- 一格的相对熵贡献 P·log(P/Q)（Lean 中 log 0 = 0，x/0 = 0，与 0·log 0 = 0 的约定一致）。 -/
def klTerm (P Q : ℝ) : ℝ := P * log (P / Q)

/-- 2×2 表（(1,1) 格为 a，边缘为 p、q）相对于独立分布 p⊗q 的相对熵。 -/
def D2 (p q a : ℝ) : ℝ :=
  klTerm a (p * q) + klTerm (p - a) (p * (1 - q)) + klTerm (q - a) ((1 - p) * q)
    + klTerm (1 - p - q + a) ((1 - p) * (1 - q))

/-- 合法的 2×2 表：四格都非负。 -/
structure Adm (p q a : ℝ) : Prop where
  a_nonneg : 0 ≤ a
  a_le_p : a ≤ p
  a_le_q : a ≤ q
  sum_le : p + q - a ≤ 1

/-- 关键不等式：x ≥ 0，y ≥ 0，y = 0 ⇒ x = 0，c > 0 时，
    x·log c + x − c·y ≤ x·log(x/y)。只用到 log z ≤ z − 1。 -/
lemma key (x y c : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : y = 0 → x = 0) (hc : 0 < c) :
    x * log c + x - c * y ≤ x * log (x / y) := by
  rcases hx.eq_or_lt with h0 | hx'
  · subst h0
    have : 0 ≤ c * y := mul_nonneg hc.le hy
    simp only [zero_mul, zero_div, log_zero, mul_zero]
    linarith
  · have hy' : 0 < y := by
      rcases hy.eq_or_lt with h | h
      · exact absurd (hxy h.symm) hx'.ne'
      · exact h
    -- log(c·y/x) ≤ c·y/x − 1
    have hz : 0 < c * y / x := by positivity
    have h2 : log (c * y / x) ≤ c * y / x - 1 := log_le_sub_one_of_pos hz
    have h1 : log (x / y) = log c - log (c * y / x) := by
      rw [← log_div hc.ne' hz.ne']
      congr 1
      field_simp
    have h3 : x * (c * y / x - 1) = c * y - x := by
      field_simp
    rw [h1]
    nlinarith [mul_le_mul_of_nonneg_left h2 hx'.le]

/-- 每一片：D2 ≥ a·log(a/(pq)) + (pq − a)。 -/
lemma D2_lower {p q a : ℝ} (h : Adm p q a) :
    a * log (a / (p * q)) + (p * q - a) ≤ D2 p q a := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have hp0 : 0 ≤ p := le_trans ha0 hap
  have hq0 : 0 ≤ q := le_trans ha0 haq
  have hp1 : p ≤ 1 := by linarith
  have hq1 : q ≤ 1 := by linarith
  -- 三个合并的格子，各自用 key（c = 1）
  have c2 := key (p - a) (p * (1 - q)) 1 (by linarith)
    (mul_nonneg hp0 (by linarith))
    (by
      intro hz
      rcases mul_eq_zero.mp hz with h | h
      · linarith
      · linarith)
    one_pos
  have c3 := key (q - a) ((1 - p) * q) 1 (by linarith)
    (mul_nonneg (by linarith) hq0)
    (by
      intro hz
      rcases mul_eq_zero.mp hz with h | h
      · linarith
      · linarith)
    one_pos
  have c4 := key (1 - p - q + a) ((1 - p) * (1 - q)) 1 (by linarith)
    (mul_nonneg (by linarith) (by linarith))
    (by
      intro hz
      rcases mul_eq_zero.mp hz with h | h
      · linarith
      · linarith)
    one_pos
  simp only [log_one, mul_zero, zero_add, one_mul] at c2 c3 c4
  unfold D2 klTerm
  nlinarith [c2, c3, c4]

section Abstract

variable {ι : Type*} (s : Finset ι) (P p q a : ι → ℝ)

/-- 剩余信息 I = Σ_t P(t)·D_t（条件互信息的显式公式）。 -/
def Ival : ℝ := ∑ t ∈ s, P t * D2 (p t) (q t) (a t)
/-- 预测接触率（不上色的接触面）K = Σ_t P(t)·p_t·q_t。 -/
def Kval : ℝ := ∑ t ∈ s, P t * (p t * q t)
/-- 实际接触率 R = Σ_t P(t)·a_t。 -/
def Rval : ℝ := ∑ t ∈ s, P t * a t

variable {s P p q a}

lemma Rval_nonneg (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t)) :
    0 ≤ Rval s P a :=
  Finset.sum_nonneg fun t ht => mul_nonneg (hP t ht) (hA t ht).a_nonneg

/-- 对一切 c > 0：R·log c + K − c·K ≤ I。 -/
theorem lower_bound_c (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (c : ℝ) (hc : 0 < c) :
    Rval s P a * log c + Kval s P p q - c * Kval s P p q ≤ Ival s P p q a := by
  have hterm : ∀ t ∈ s, P t * (a t * log c + p t * q t - c * (p t * q t))
      ≤ P t * D2 (p t) (q t) (a t) := by
    intro t ht
    obtain ⟨ha0, hap, haq, hs⟩ := hA t ht
    have hp0 : 0 ≤ p t := le_trans ha0 hap
    have hq0 : 0 ≤ q t := le_trans ha0 haq
    have hk := key (a t) (p t * q t) c ha0 (mul_nonneg hp0 hq0)
      (by
        intro hz
        rcases mul_eq_zero.mp hz with h | h
        · linarith
        · linarith)
      hc
    have hd := D2_lower (hA t ht)
    apply mul_le_mul_of_nonneg_left _ (hP t ht)
    linarith
  calc Rval s P a * log c + Kval s P p q - c * Kval s P p q
      = ∑ t ∈ s, P t * (a t * log c + p t * q t - c * (p t * q t)) := by
        unfold Rval Kval
        rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun t _ => by ring
    _ ≤ ∑ t ∈ s, P t * D2 (p t) (q t) (a t) := Finset.sum_le_sum hterm
    _ = Ival s P p q a := rfl

/-- 论文定理 A 的不等式：K > 0 时 K·ψ(R/K) ≤ I。 -/
theorem lower_bound_psi (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) :
    Kval s P p q * ψ (Rval s P a / Kval s P p q) ≤ Ival s P p q a := by
  have hR := Rval_nonneg hP hA
  rcases hR.eq_or_lt with h0 | hRpos
  · -- R = 0：对一切 c > 0 有 K(1 − c) ≤ I，于是 K ≤ I
    rw [← h0]
    simp only [ψ, zero_div, zero_mul, sub_zero, zero_add, mul_one]
    by_contra hlt
    push Not at hlt
    have hc : 0 < (Kval s P p q - Ival s P p q a) / (2 * Kval s P p q) := by
      apply div_pos <;> linarith
    have h1 := lower_bound_c hP hA _ hc
    rw [← h0] at h1
    have e : (Kval s P p q - Ival s P p q a) / (2 * Kval s P p q) * Kval s P p q
        = (Kval s P p q - Ival s P p q a) / 2 := by field_simp
    simp only [zero_mul, zero_add] at h1
    nlinarith [h1, e]
  · have h1 := lower_bound_c hP hA (Rval s P a / Kval s P p q) (div_pos hRpos hK)
    have : Kval s P p q * ψ (Rval s P a / Kval s P p q)
        = Rval s P a * log (Rval s P a / Kval s P p q) + Kval s P p q
          - Rval s P a / Kval s P p q * Kval s P p q := by
      unfold ψ; field_simp; ring
    linarith

/-- R = 0 ⇒ I ≥ K（一个接触都没有时，剩余信息至少是 K）。 -/
theorem no_contact (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) (hR : Rval s P a = 0) : Kval s P p q ≤ Ival s P p q a := by
  have := lower_bound_psi hP hA hK
  rw [hR, zero_div] at this
  simpa [ψ] using this

/-- 归一化后：Î = I/K ≥ ψ(R/K)。 -/
theorem ihat_ge_psi (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) :
    ψ (Rval s P a / Kval s P p q) ≤ Ival s P p q a / Kval s P p q := by
  rw [le_div_iff₀ hK, mul_comm]
  exact lower_bound_psi hP hA hK

/-- Î < 1 ⇒ R > 0。 -/
theorem contact_of_ihat_lt_one (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) (h : Ival s P p q a / Kval s P p q < 1) : 0 < Rval s P a := by
  rcases (Rval_nonneg hP hA).eq_or_lt with h0 | hpos
  · have := ihat_ge_psi hP hA hK
    rw [← h0, zero_div] at this
    simp [ψ] at this
    linarith
  · exact hpos

/-- 命题 C 的上界（每一片）：0 < p, q < 1 时 D2 ≤ (a − pq)² / (p(1−p)q(1−q))。 -/
theorem D2_le_chi2 {p q a : ℝ} (h : Adm p q a) (hp : 0 < p) (hp1 : p < 1)
    (hq : 0 < q) (hq1 : q < 1) :
    D2 p q a ≤ (a - p * q) ^ 2 / (p * (1 - p) * (q * (1 - q))) := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  -- 每格：P log(P/Q) ≤ P(P/Q − 1)
  have cell : ∀ P Q : ℝ, 0 ≤ P → 0 < Q → klTerm P Q ≤ P * (P / Q - 1) := by
    intro P Q hP hQ
    unfold klTerm
    rcases hP.eq_or_lt with h0 | hPpos
    · subst h0; simp
    · exact mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (div_pos hPpos hQ)) hP
  have e1 := cell a (p * q) ha0 (mul_pos hp hq)
  have e2 := cell (p - a) (p * (1 - q)) (by linarith) (mul_pos hp (by linarith))
  have e3 := cell (q - a) ((1 - p) * q) (by linarith) (mul_pos (by linarith) hq)
  have e4 := cell (1 - p - q + a) ((1 - p) * (1 - q)) (by linarith)
    (mul_pos (by linarith) (by linarith))
  have hsum : a * (a / (p * q) - 1) + (p - a) * ((p - a) / (p * (1 - q)) - 1)
      + (q - a) * ((q - a) / ((1 - p) * q) - 1)
      + (1 - p - q + a) * ((1 - p - q + a) / ((1 - p) * (1 - q)) - 1)
      = (a - p * q) ^ 2 / (p * (1 - p) * (q * (1 - q))) := by
    have h1 : (1 - p) ≠ 0 := by linarith
    have h2 : (1 - q) ≠ 0 := by linarith
    field_simp
    ring
  unfold D2
  linarith

end Abstract

/-- ψ(y) > 0 当 y > 0 且 y ≠ 1。 -/
lemma psi_pos {y : ℝ} (hy : 0 < y) (hy1 : y ≠ 1) : 0 < ψ y := by
  have hinv : 0 < y⁻¹ := inv_pos.mpr hy
  have hne : y⁻¹ ≠ 1 := by
    intro h; apply hy1; rw [← inv_inv y, h, inv_one]
  have := log_lt_sub_one_of_pos hinv hne
  rw [log_inv] at this
  -- −log y < 1/y − 1，乘以 y
  have h2 : y * (-log y) < y * (y⁻¹ - 1) := mul_lt_mul_of_pos_left this hy
  have h3 : y * (y⁻¹ - 1) = 1 - y := by field_simp
  unfold ψ
  nlinarith [h2, h3]

/-- 稳定性：若对一切 c > 0 有 R log c + K − cK ≤ I，K > 0，0 < ε < 1，
    且 I/K < min(ψ(1+ε), ψ(1−ε))，则 |R/K − 1| < ε。 -/
lemma stability {I K R ε : ℝ} (hK : 0 < K) (hε : 0 < ε) (hε1 : ε < 1)
    (H : ∀ c : ℝ, 0 < c → R * log c + K - c * K ≤ I)
    (hI : I / K < min (ψ (1 + ε)) (ψ (1 - ε))) : |R / K - 1| < ε := by
  set x := R / K with hx
  have hR : R = x * K := by rw [hx]; field_simp
  have hIK : I < K * min (ψ (1 + ε)) (ψ (1 - ε)) := by
    rw [div_lt_iff₀ hK] at hI; linarith
  rw [abs_lt]
  constructor
  · -- 下界：x > 1 − ε
    by_contra hle
    push Not at hle
    have hlog : log (1 - ε) < 0 := log_neg (by linarith) (by linarith)
    have h := H (1 - ε) (by linarith)
    rw [hR] at h
    -- x ≤ 1 − ε ⇒ x·log(1−ε) ≥ (1−ε)·log(1−ε)
    have hx' : (1 - ε) * log (1 - ε) ≤ x * log (1 - ε) := by
      apply mul_le_mul_of_nonpos_right _ hlog.le; linarith
    have hmin : min (ψ (1 + ε)) (ψ (1 - ε)) ≤ ψ (1 - ε) := min_le_right _ _
    have : K * ψ (1 - ε) ≤ I := by
      unfold ψ; nlinarith [mul_le_mul_of_nonneg_left hx' hK.le]
    nlinarith [mul_le_mul_of_nonneg_left hmin hK.le]
  · -- 上界：x < 1 + ε
    by_contra hle
    push Not at hle
    have hlog : 0 < log (1 + ε) := log_pos (by linarith)
    have h := H (1 + ε) (by linarith)
    rw [hR] at h
    have hx' : (1 + ε) * log (1 + ε) ≤ x * log (1 + ε) := by
      apply mul_le_mul_of_nonneg_right _ hlog.le; linarith
    have hmin : min (ψ (1 + ε)) (ψ (1 - ε)) ≤ ψ (1 + ε) := min_le_left _ _
    have : K * ψ (1 + ε) ≤ I := by
      unfold ψ; nlinarith [mul_le_mul_of_nonneg_left hx' hK.le]
    nlinarith [mul_le_mul_of_nonneg_left hmin hK.le]

/-- 抽象的定理 B：一列 (I_m, K_m, R_m)，每一项都满足 lower_bound_c 的结论，
    K_m 最终为正，I_m/K_m → 0，则 R_m/K_m → 1。 -/
theorem ratio_tendsto_one (I K R : ℕ → ℝ)
    (H : ∀ m, ∀ c : ℝ, 0 < c → R m * log c + K m - c * K m ≤ I m)
    (hK : ∀ᶠ m in atTop, 0 < K m)
    (hI : Tendsto (fun m => I m / K m) atTop (𝓝 0)) :
    Tendsto (fun m => R m / K m) atTop (𝓝 1) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  set ε' := min ε (1 / 2) with hε'
  have hε'pos : 0 < ε' := lt_min hε (by norm_num)
  have hε'1 : ε' < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hm : 0 < min (ψ (1 + ε')) (ψ (1 - ε')) :=
    lt_min (psi_pos (by linarith) (by linarith)) (psi_pos (by linarith) (by linarith))
  rw [Metric.tendsto_atTop] at hI
  obtain ⟨M1, hM1⟩ := hI _ hm
  obtain ⟨M2, hM2⟩ := eventually_atTop.mp hK
  refine ⟨max M1 M2, fun m hm' => ?_⟩
  have hKm := hM2 m (le_trans (le_max_right _ _) hm')
  have hIm := hM1 m (le_trans (le_max_left _ _) hm')
  rw [Real.dist_eq, sub_zero] at hIm
  have hIm' : I m / K m < min (ψ (1 + ε')) (ψ (1 - ε')) := lt_of_le_of_lt (le_abs_self _) hIm
  rw [Real.dist_eq]
  exact lt_of_lt_of_le (stability hKm hε'pos hε'1 (H m) hIm') (min_le_left _ _)

/-! ## 第二部分：数论实例 -/

/-- 样本空间 Ω_N = {0 ≤ n < N : gcd(N, n) = 1}；N ≥ 2 时就是 {1 ≤ n ≤ N−1 : gcd(n, N) = 1}，
    元素个数是欧拉函数 φ(N)。 -/
def Ω (N : ℕ) : Finset ℕ := (range N).filter (fun n => N.Coprime n)

/-- 第 t 片：Ω_N 中满足 n ≡ t (mod W) 的点。 -/
def slice (N W t : ℕ) : Finset ℕ := (Ω N).filter (fun n => n % W = t)

/-- 实际接触点：n 与 N − n 都是素数。 -/
def contact (N : ℕ) (n : ℕ) : Prop := n.Prime ∧ (N - n).Prime

instance (N n : ℕ) : Decidable (contact N n) := by unfold contact; infer_instance

def cnt (N W t : ℕ) : ℝ := (slice N W t).card
def Pw (N W t : ℕ) : ℝ := cnt N W t / (Ω N).card
def pw (N W t : ℕ) : ℝ := ((slice N W t).filter (fun n => n.Prime)).card / cnt N W t
def qw (N W t : ℕ) : ℝ := ((slice N W t).filter (fun n => (N - n).Prime)).card / cnt N W t
def aw (N W t : ℕ) : ℝ := ((slice N W t).filter (fun n => contact N n)).card / cnt N W t

/-- 剩余信息、预测接触率、实际接触率，以及归一化剩余信息 Î。 -/
def I_N (N W : ℕ) : ℝ := Ival (range W) (Pw N W) (pw N W) (qw N W) (aw N W)
def K_N (N W : ℕ) : ℝ := Kval (range W) (Pw N W) (pw N W) (qw N W)
def R_N (N W : ℕ) : ℝ := Rval (range W) (Pw N W) (aw N W)
def Ihat (N W : ℕ) : ℝ := I_N N W / K_N N W

lemma Pw_nonneg (N W t : ℕ) : 0 ≤ Pw N W t := by
  unfold Pw cnt; positivity

lemma adm (N W t : ℕ) : Adm (pw N W t) (qw N W t) (aw N W t) := by
  set S := slice N W t
  set A := S.filter (fun n => n.Prime)
  set B := S.filter (fun n => (N - n).Prime)
  have hAB : S.filter (fun n => contact N n) = A ∩ B := by
    unfold contact; rw [Finset.filter_and]
  have hcAB : (S.filter (fun n => contact N n)).card = (A ∩ B).card := by rw [hAB]
  have h1 : (A ∩ B).card ≤ A.card := Finset.card_le_card Finset.inter_subset_left
  have h2 : (A ∩ B).card ≤ B.card := Finset.card_le_card Finset.inter_subset_right
  have h3 : A.card + B.card = (A ∪ B).card + (A ∩ B).card :=
    (Finset.card_union_add_card_inter A B).symm
  have h4 : (A ∪ B).card ≤ S.card :=
    Finset.card_le_card (Finset.union_subset (Finset.filter_subset _ _) (Finset.filter_subset _ _))
  have h1' : ((A ∩ B).card : ℝ) ≤ A.card := by exact_mod_cast h1
  have h2' : ((A ∩ B).card : ℝ) ≤ B.card := by exact_mod_cast h2
  have h34 : (A.card : ℝ) + B.card - (A ∩ B).card ≤ S.card := by
    have : A.card + B.card ≤ S.card + (A ∩ B).card := by omega
    have : ((A.card + B.card : ℕ) : ℝ) ≤ ((S.card + (A ∩ B).card : ℕ) : ℝ) := by exact_mod_cast this
    push_cast at this; linarith
  unfold pw qw aw cnt
  rw [hcAB]
  rcases (Nat.zero_le S.card).eq_or_lt with h0 | hpos
  · rw [← h0]; simp only [Nat.cast_zero, div_zero]
    exact ⟨le_refl _, le_refl _, le_refl _, by norm_num⟩
  · have hS : (0 : ℝ) < S.card := by exact_mod_cast hpos
    refine ⟨by positivity, ?_, ?_, ?_⟩
    · exact div_le_div_of_nonneg_right h1' hS.le
    · exact div_le_div_of_nonneg_right h2' hS.le
    · rw [← add_div, ← sub_div, div_le_one hS]; exact h34

/-- 定理 A（数论形式）：若预测接触率 K > 0 且 Î < 1，则 N = p + q，
    p、q 都是素数且都与 N 互素。这一步对任何 W 成立。 -/
theorem theoremA (N W : ℕ) (hK : 0 < K_N N W) (h : Ihat N W < 1) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N ∧ N.Coprime p ∧ N.Coprime q := by
  have hR : 0 < R_N N W :=
    contact_of_ihat_lt_one (fun t _ => Pw_nonneg N W t) (fun t _ => adm N W t) hK h
  -- 若没有接触点，则每片的 a_t = 0，从而 R = 0，矛盾
  by_contra hno
  push Not at hno
  have ha : ∀ t, aw N W t = 0 := by
    intro t
    unfold aw
    have : (slice N W t).filter (fun n => contact N n) = ∅ := by
      apply Finset.filter_eq_empty_iff.mpr
      intro n hn hc
      simp only [slice, Ω, Finset.mem_filter, Finset.mem_range] at hn
      obtain ⟨⟨hnN, hcop⟩, _⟩ := hn
      have hle : n ≤ N := hnN.le
      have hcop' : N.Coprime (N - n) := by
        have := (Nat.coprime_self_sub_left hle).mpr hcop.symm
        exact this.symm
      exact hno n (N - n) hc.1 hc.2 (Nat.add_sub_cancel' hle) hcop hcop'
    rw [this]; simp
  have : R_N N W = 0 := by
    unfold R_N Rval
    simp [ha]
  linarith

/-- 每个 N、W 的 (I, K, R) 都满足 lower_bound_c。 -/
lemma lower_bound_N (N W : ℕ) (c : ℝ) (hc : 0 < c) :
    R_N N W * log c + K_N N W - c * K_N N W ≤ I_N N W :=
  lower_bound_c (fun t _ => Pw_nonneg N W t) (fun t _ => adm N W t) c hc


/-- r*(N)：Ω_N 中的接触点个数，即 n 与 N − n 都是素数且 gcd(N, n) = 1 的 n 的个数。 -/
def rstar (N : ℕ) : ℕ := ((Ω N).filter (fun n => contact N n)).card

/-- R·|Ω_N| = r*(N)（W > 0 时；各片恰好划分 Ω_N）。 -/
lemma R_mul_card (N W : ℕ) (hW : 0 < W) : R_N N W * (Ω N).card = rstar N := by
  set c : ℕ → ℕ := fun t => ((slice N W t).filter (fun n => contact N n)).card
  have hterm : ∀ t, Pw N W t * aw N W t * (Ω N).card = c t := by
    intro t
    unfold Pw aw cnt
    have hsub : c t ≤ (slice N W t).card := Finset.card_le_card (Finset.filter_subset _ _)
    have hsl : (slice N W t).card ≤ (Ω N).card := Finset.card_le_card (Finset.filter_subset _ _)
    rcases (Nat.zero_le (slice N W t).card).eq_or_lt with h0 | hpos
    · have : c t = 0 := by omega
      simp only [c] at this
      rw [← h0, this]; simp [c, this]
    · have hO : (0 : ℝ) < (Ω N).card := by exact_mod_cast (lt_of_lt_of_le hpos hsl)
      have hS : (0 : ℝ) < (slice N W t).card := by exact_mod_cast hpos
      field_simp
      simp [c]
  have hsum : rstar N = ∑ t ∈ range W, c t := by
    unfold rstar
    rw [Finset.card_eq_sum_card_fiberwise (f := fun n => n % W) (t := range W)]
    · apply Finset.sum_congr rfl
      intro t _
      simp only [c, slice, Finset.filter_filter]
      congr 1
      apply Finset.filter_congr
      intro n _
      exact and_comm
    · intro n _
      exact Finset.mem_range.mpr (Nat.mod_lt n hW)
  unfold R_N Rval
  rw [Finset.sum_mul, hsum]
  push_cast
  exact Finset.sum_congr rfl fun t _ => hterm t

/-! ## 熵公设与推论 -/

/-- 分辨率 w(N) = max(1, ⌊log₂⌊log₂ N⌋⌋)，模数 W = 不超过 w 的素数之积。 -/
def wN (N : ℕ) : ℕ := max 1 (Nat.log 2 (Nat.log 2 N))
def WN (N : ℕ) : ℕ := primorial (wN N)

/-- 熵公设 E（论文 5.2 节）：沿偶数 N = 2m，预测接触率最终为正，且 Î → 0。
    这是一个命题，本文件从不证明它，只把它当作假设。 -/
def EntropyPostulate : Prop :=
  (∀ᶠ m in atTop, 0 < K_N (2 * m) (WN (2 * m))) ∧
    Tendsto (fun m => Ihat (2 * m) (WN (2 * m))) atTop (𝓝 0)

/-- 弱熵公设 E′：从某个 M 起，K > 0 且 Î < 1。 -/
def WeakEntropyPostulate (M : ℕ) : Prop :=
  ∀ m ≥ M, 0 < K_N (2 * m) (WN (2 * m)) ∧ Ihat (2 * m) (WN (2 * m)) < 1

theorem weak_of_entropy (hE : EntropyPostulate) : ∃ M, WeakEntropyPostulate M := by
  obtain ⟨hK, hI⟩ := hE
  have h1 : ∀ᶠ m in atTop, Ihat (2 * m) (WN (2 * m)) < 1 :=
    hI.eventually (gt_mem_nhds one_pos)
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hK.and h1)
  exact ⟨M, fun m hm => hM m hm⟩

/-- 推论 A′：弱熵公设 ⇒ 从 2M 起每个偶数都是两个素数之和。 -/
theorem goldbach_of_weak {M : ℕ} (hW : WeakEntropyPostulate M) :
    ∀ m ≥ M, ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * m := by
  intro m hm
  obtain ⟨hK, hI⟩ := hW m hm
  obtain ⟨p, q, hp, hq, hpq, -, -⟩ := theoremA _ _ hK hI
  exact ⟨p, q, hp, hq, hpq⟩

/-- 熵公设 ⇒ 足够大的偶数都是两个素数之和。 -/
theorem goldbach_eventually (hE : EntropyPostulate) :
    ∃ M, ∀ m ≥ M, ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * m := by
  obtain ⟨M, hM⟩ := weak_of_entropy hE
  exact ⟨M, goldbach_of_weak hM⟩

/-- 推论 A″：有效熵公设（门槛 2M ≤ 4·10¹⁸）加上计算验证（作为显式假设）⇒ 完整的哥德巴赫猜想。
    计算验证（Oliveira e Silva–Herzog–Pardi 2014）不在 Lean 中检查，只作为前提。 -/
theorem goldbach_of_effective {M : ℕ} (hM : 2 * M ≤ 4 * 10 ^ 18) (hW : WeakEntropyPostulate M)
    (hverified : ∀ m, 2 ≤ m → 2 * m ≤ 4 * 10 ^ 18 → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * m) :
    ∀ m, 2 ≤ m → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = 2 * m := by
  intro m hm
  by_cases h : 2 * m ≤ 4 * 10 ^ 18
  · exact hverified m hm h
  · exact goldbach_of_weak hW m (by omega)

/-- 定理 B（第一步，完全检查）：熵公设 ⇒ R/K → 1，即实际接触率渐近等于预测接触率。 -/
theorem ratio_of_entropy (hE : EntropyPostulate) :
    Tendsto (fun m => R_N (2 * m) (WN (2 * m)) / K_N (2 * m) (WN (2 * m))) atTop (𝓝 1) :=
  ratio_tendsto_one (fun m => I_N (2 * m) (WN (2 * m))) (fun m => K_N (2 * m) (WN (2 * m)))
    (fun m => R_N (2 * m) (WN (2 * m))) (fun _ c hc => lower_bound_N _ _ c hc) hE.1 hE.2

/-- 定理 B（第二步）：若再假设“引理 K”——预测接触率乘以点数，渐近等于 S(N)·N/(log N)²，
    这里 S 是任意给定的函数（论文中是奇异级数，引理 K 的证明用到 Siegel–Walfisz 定理，
    本文件不检查）——则实际接触点个数 r*(N)（= R·|Ω_N|，见 R_mul_card）也渐近等于 S(N)·N/(log N)²。 -/
theorem theoremB (hE : EntropyPostulate) (S : ℕ → ℝ)
    (hLemmaK : Tendsto (fun m => K_N (2 * m) (WN (2 * m)) * ((Ω (2 * m)).card : ℝ)
        * log (2 * m) ^ 2 / (S (2 * m) * (2 * m))) atTop (𝓝 1)) :
    Tendsto (fun m => (rstar (2 * m) : ℝ) * log (2 * m) ^ 2 / (S (2 * m) * (2 * m)))
      atTop (𝓝 1) := by
  have h := (ratio_of_entropy hE).mul hLemmaK
  rw [one_mul] at h
  apply h.congr'
  filter_upwards [hE.1] with m hm
  have hW : 0 < WN (2 * m) := primorial_pos _
  rw [← R_mul_card _ _ hW]
  have hK := hm.ne'
  field_simp

end GoldbachEntropy
