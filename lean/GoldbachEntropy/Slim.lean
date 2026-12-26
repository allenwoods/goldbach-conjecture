/-
  三刀瘦身法（Three-Cut Slimming）的 Lean 4 形式化验证

  本文件证明：对论文中的归一化互信息公设 Î_W(N) < 1，依次砍掉三层“多余脂肪”：
  * 第一刀（砍掉双侧惩罚）：用单侧接触亏损 dMinus / IhatMinus 替代完整的 2×2 双侧互信息 D2 / Ihat。
      - `ihatMinus_le_ihat`：IhatMinus N W ≤ Ihat N W（严格不强于原公设）
      - `theoremA_slim1`：K > 0 且 IhatMinus < 1 依然推出 N = p + q（互素素数对）
      - `witness_N10`：在真实素数 N = 10, W = 1 处，IhatMinus 10 1 = 0 < 1 < Ihat 10 1（证明第一刀严格更弱！）
  * 第二刀（拆掉走廊隔板）：固定 W = 1，只在单一互素大厅 Ω_N = {gcd(n, N) = 1} 上计算，无需 Siegel–Walfisz。
      - `K_N_one_pos`：对一切 N ≥ 3，无条件有 0 < K_N N 1（连 K > 0 的前提都省掉了！）
      - `theoremA_slim2`：N ≥ 3 且 IhatMinus N 1 < 1 ⇒ N = p + q（互素素数对）
      - `dMinus_div_le_chi2` & `unconditioned_headroom`：解释为何不切奇素数 3, 5, 7… 只消耗 < 1/7 的预算
  * 第三刀（直抵等价最小核）：沿夹逼链压到最底层 ψMinus (R_N N 1 / K_N N 1) < 1。
      - `slim_hierarchy`：Ihat N 1 < 1 ⇒ IhatMinus N 1 < 1 ⇒ ψMinus (R_N N 1 / K_N N 1) < 1
      - `minimal_core_iff_goldbach`：ψMinus (R_N N 1 / K_N N 1) < 1 ↔ ∃ 互素素数 p + q = N

  本文件不含 sorry，也不引入自定义 axiom。
-/
import GoldbachEntropy.Basic

open Real Finset

noncomputable section

namespace GoldbachEntropy

/-! ## 第一刀：定义单侧接触亏损散度与单侧函数 ψ⁻ -/

/-- 二元相对熵 d(a ‖ b) = a·log(a/b) + (1−a)·log((1−a)/(1−b))。 -/
def dBin (a b : ℝ) : ℝ := klTerm a b + klTerm (1 - a) (1 - b)

/-- 单侧接触亏损散度：只在“实际接触低于独立预测”（a < b）时计分，正相关（a ≥ b）归零。 -/
def dMinus (a b : ℝ) : ℝ := if a < b then dBin a b else 0

/-- 单侧碗形函数 ψ⁻(x)：x < 1 时等于 ψ(x)，x ≥ 1 时平铺为 0。 -/
def ψMinus (x : ℝ) : ℝ := if x < 1 then ψ x else 0

/-- 辅助：从合法 2×2 表 Adm p q a 提取边际与乘积边界。 -/
lemma adm_bounds {p q a : ℝ} (h : Adm p q a) :
    0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ q ∧ q ≤ 1 ∧ 0 ≤ p * q ∧ p * q ≤ 1 ∧
      (p * q = 0 → a = 0) ∧ (1 - p * q = 0 → 1 - a = 0) := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have hp0 : 0 ≤ p := le_trans ha0 hap
  have hq0 : 0 ≤ q := le_trans ha0 haq
  have hp1 : p ≤ 1 := by linarith
  have hq1 : q ≤ 1 := by linarith
  have hpq0 : 0 ≤ p * q := mul_nonneg hp0 hq0
  have hpq1 : p * q ≤ 1 := by nlinarith
  refine ⟨hp0, hp1, hq0, hq1, hpq0, hpq1, ?_, ?_⟩
  · intro hz
    rcases mul_eq_zero.mp hz with hp | hq
    · linarith
    · linarith
  · intro hz
    have hmul : p * q = 1 := by linarith
    have hp_eq : p = 1 := by nlinarith
    have hq_eq : q = 1 := by nlinarith
    linarith

/-- 二元相对熵非负。 -/
lemma dBin_nonneg {p q a : ℝ} (h : Adm p q a) : 0 ≤ dBin a (p * q) := by
  obtain ⟨_, _, _, _, hpq0, hpq1, h0, h1⟩ := adm_bounds h
  have ha0 : 0 ≤ a := h.a_nonneg
  have ha1 : a ≤ 1 := by linarith [h.a_le_p, h.a_le_q, h.sum_le]
  have k1 := key a (p * q) 1 ha0 hpq0 h0 one_pos
  have k2 := key (1 - a) (1 - p * q) 1 (by linarith) (by linarith) h1 one_pos
  simp only [log_one, mul_zero, zero_add, one_mul] at k1 k2
  unfold dBin klTerm
  linarith

/-- 数据处理不等式：把 2×2 表的非接触三格合并后，相对熵只减不增（dBin ≤ D2）。 -/
lemma dBin_le_D2 {p q a : ℝ} (h : Adm p q a) : dBin a (p * q) ≤ D2 p q a := by
  obtain ⟨hp0, hp1, hq0, hq1, _, _, _, h1⟩ := adm_bounds h
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have ha1 : a ≤ 1 := by linarith
  rcases ha1.eq_or_lt with h_eq | ha_lt
  · -- a = 1 时迫使 p = 1, q = 1，两边都等于 0
    have hp_eq : p = 1 := by linarith
    have hq_eq : q = 1 := by linarith
    subst h_eq hp_eq hq_eq
    simp [dBin, D2, klTerm]
  · -- a < 1 时 1 − a > 0，从而 1 − pq > 0
    have h1a : 0 < 1 - a := by linarith
    have h1pq : 0 < 1 - p * q := by
      have : 0 ≤ 1 - p * q := by nlinarith
      rcases this.eq_or_lt with hz | hpos
      · exact absurd (h1 hz.symm) h1a.ne'
      · exact hpos
    set c : ℝ := (1 - a) / (1 - p * q)
    have hc : 0 < c := div_pos h1a h1pq
    have k2 := key (p - a) (p * (1 - q)) c (by linarith) (mul_nonneg hp0 (by linarith))
      (fun hz => by rcases mul_eq_zero.mp hz with hp | hq <;> linarith) hc
    have k3 := key (q - a) ((1 - p) * q) c (by linarith) (mul_nonneg (by linarith) hq0)
      (fun hz => by rcases mul_eq_zero.mp hz with hp | hq <;> linarith) hc
    have k4 := key (1 - p - q + a) ((1 - p) * (1 - q)) c (by linarith)
      (mul_nonneg (by linarith) (by linarith))
      (fun hz => by rcases mul_eq_zero.mp hz with hp | hq <;> linarith) hc
    have hcancel : c * (1 - p * q) = 1 - a := by
      dsimp [c]; field_simp
    unfold dBin D2 klTerm
    dsimp [c] at k2 k3 k4 hcancel
    linarith

lemma dMinus_nonneg {p q a : ℝ} (h : Adm p q a) : 0 ≤ dMinus a (p * q) := by
  unfold dMinus
  split_ifs
  · exact dBin_nonneg h
  · exact le_refl 0

lemma dMinus_le_D2 {p q a : ℝ} (h : Adm p q a) : dMinus a (p * q) ≤ D2 p q a := by
  unfold dMinus
  split_ifs
  · exact dBin_le_D2 h
  · exact le_trans (dBin_nonneg h) (dBin_le_D2 h)

section AbstractSlim

variable {ι : Type*} (s : Finset ι) (P p q a : ι → ℝ)

/-- 单侧剩余信息 I⁻ = Σ_t P(t)·dMinus(a_t, p_t·q_t)。 -/
def IvalMinus : ℝ := ∑ t ∈ s, P t * dMinus (a t) (p t * q t)

variable {s P p q a}

lemma IvalMinus_nonneg (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t)) :
    0 ≤ IvalMinus s P p q a :=
  Finset.sum_nonneg fun t ht => mul_nonneg (hP t ht) (dMinus_nonneg (hA t ht))

lemma IvalMinus_le_Ival (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t)) :
    IvalMinus s P p q a ≤ Ival s P p q a :=
  Finset.sum_le_sum fun t ht => mul_le_mul_of_nonneg_left (dMinus_le_D2 (hA t ht)) (hP t ht)

/-- 单侧版关键下界：对一切 0 < c ≤ 1，有 R·log c + K − c·K ≤ I⁻。 -/
theorem lower_bound_c_minus (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (c : ℝ) (hc : 0 < c) (hc1 : c ≤ 1) :
    Rval s P a * log c + Kval s P p q - c * Kval s P p q ≤ IvalMinus s P p q a := by
  have hterm : ∀ t ∈ s, P t * (a t * log c + p t * q t - c * (p t * q t))
      ≤ P t * dMinus (a t) (p t * q t) := by
    intro t ht
    obtain ⟨_, _, _, _, hpq0, hpq1, h0, h1⟩ := adm_bounds (hA t ht)
    have ha0 : 0 ≤ a t := (hA t ht).a_nonneg
    have ha1 : a t ≤ 1 := by linarith [(hA t ht).a_le_p, (hA t ht).a_le_q, (hA t ht).sum_le]
    apply mul_le_mul_of_nonneg_left _ (hP t ht)
    unfold dMinus
    split_ifs with hlt
    · have k1 := key (a t) (p t * q t) c ha0 hpq0 h0 hc
      have k2 := key (1 - a t) (1 - p t * q t) 1 (by linarith) (by linarith) h1 one_pos
      simp only [log_one, mul_zero, zero_add, one_mul] at k2
      unfold dBin klTerm
      linarith
    · -- a_t ≥ p_t·q_t：因为 0 < c ≤ 1，所以 log c ≤ 0 且 log c ≤ c − 1
      have hlog_np : log c ≤ 0 := log_nonpos hc.le hc1
      have hlog_sub : log c ≤ c - 1 := log_le_sub_one_of_pos hc
      have h_le : p t * q t ≤ a t := le_of_not_gt hlt
      have m1 : a t * log c ≤ (p t * q t) * log c := mul_le_mul_of_nonpos_right h_le hlog_np
      have m2 : (p t * q t) * log c ≤ (p t * q t) * (c - 1) :=
        mul_le_mul_of_nonneg_left hlog_sub hpq0
      linarith
  calc Rval s P a * log c + Kval s P p q - c * Kval s P p q
      = ∑ t ∈ s, P t * (a t * log c + p t * q t - c * (p t * q t)) := by
        unfold Rval Kval
        rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun t _ => by ring
    _ ≤ ∑ t ∈ s, P t * dMinus (a t) (p t * q t) := Finset.sum_le_sum hterm
    _ = IvalMinus s P p q a := rfl

/-- 第一刀核心不等式：K > 0 时，ψ⁻(R/K) ≤ I⁻/K。 -/
theorem ihatMinus_ge_psiMinus (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) :
    ψMinus (Rval s P a / Kval s P p q) ≤ IvalMinus s P p q a / Kval s P p q := by
  have hR := Rval_nonneg hP hA
  unfold ψMinus
  split_ifs with hlt
  · rw [le_div_iff₀ hK, mul_comm]
    rcases hR.eq_or_lt with h0 | hRpos
    · -- R = 0：取足够小的 c ∈ (0, 1] 逼出 K ≤ I⁻
      rw [← h0]
      simp only [ψ, zero_div, zero_mul, sub_zero, zero_add, mul_one]
      by_contra hltI
      push Not at hltI
      set c : ℝ := min (1 / 2) ((Kval s P p q - IvalMinus s P p q a) / (2 * Kval s P p q))
      have hc : 0 < c := lt_min (by norm_num) (div_pos (by linarith) (by linarith))
      have hc1 : c ≤ 1 := le_trans (min_le_left _ _) (by norm_num)
      have h1 := lower_bound_c_minus hP hA c hc hc1
      rw [← h0] at h1
      simp only [zero_mul, zero_add] at h1
      have hcK : c * Kval s P p q ≤ (Kval s P p q - IvalMinus s P p q a) / 2 := by
        have hm : c ≤ (Kval s P p q - IvalMinus s P p q a) / (2 * Kval s P p q) :=
          min_le_right _ _
        have : c * Kval s P p q ≤
            (Kval s P p q - IvalMinus s P p q a) / (2 * Kval s P p q) * Kval s P p q :=
          mul_le_mul_of_nonneg_right hm hK.le
        have heq : (Kval s P p q - IvalMinus s P p q a) / (2 * Kval s P p q) * Kval s P p q
            = (Kval s P p q - IvalMinus s P p q a) / 2 := by field_simp
        linarith
      linarith
    · have hc : 0 < Rval s P a / Kval s P p q := div_pos hRpos hK
      have h1 := lower_bound_c_minus hP hA (Rval s P a / Kval s P p q) hc hlt.le
      have heq : Kval s P p q * ψ (Rval s P a / Kval s P p q)
          = Rval s P a * log (Rval s P a / Kval s P p q) + Kval s P p q
            - Rval s P a / Kval s P p q * Kval s P p q := by
        unfold ψ; field_simp; ring
      linarith
  · exact div_nonneg (IvalMinus_nonneg hP hA) hK.le

end AbstractSlim

/-! ## 第一刀数论实例与严格更弱的见证（N = 10） -/

/-- 数论实例上的单侧剩余信息与归一化单侧剩余信息 Î⁻_W(N)。 -/
def I_N_minus (N W : ℕ) : ℝ := IvalMinus (range W) (Pw N W) (pw N W) (qw N W) (aw N W)
def IhatMinus (N W : ℕ) : ℝ := I_N_minus N W / K_N N W

/-- 第一刀不强于原公设：对一切 N、W，有 Î⁻_W(N) ≤ Î_W(N)。 -/
theorem ihatMinus_le_ihat (N W : ℕ) : IhatMinus N W ≤ Ihat N W := by
  unfold IhatMinus Ihat I_N_minus I_N
  have hK : 0 ≤ K_N N W := by
    unfold K_N Kval
    exact Finset.sum_nonneg fun t _ => by
      have hA := adm N W t
      have hp0 : 0 ≤ pw N W t := le_trans hA.a_nonneg hA.a_le_p
      have hq0 : 0 ≤ qw N W t := le_trans hA.a_nonneg hA.a_le_q
      exact mul_nonneg (Pw_nonneg N W t) (mul_nonneg hp0 hq0)
  exact div_le_div_of_nonneg_right
    (IvalMinus_le_Ival (fun t _ => Pw_nonneg N W t) (fun t _ => adm N W t)) hK

/-- ψ⁻(x) < 1 ⇔ x > 0（x ≥ 0 时）。 -/
lemma psiMinus_lt_one_iff {x : ℝ} (hx : 0 ≤ x) : ψMinus x < 1 ↔ 0 < x := by
  unfold ψMinus
  split_ifs with hlt
  · constructor
    · intro hpsi
      rcases hx.eq_or_lt with h0 | hpos
      · rw [← h0] at hpsi; simp [ψ] at hpsi
      · exact hpos
    · intro hpos
      have hlog : log x < 0 := log_neg hpos hlt
      unfold ψ
      nlinarith
  · constructor
    · intro _; linarith
    · intro _; norm_num

/-- 辅助：R_N N W > 0 等价于存在与 N 互素的两素数 p + q = N。 -/
lemma R_pos_iff_goldbach (N W : ℕ) (hW : 0 < W) :
    0 < R_N N W ↔ ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N ∧ N.Coprime p ∧ N.Coprime q := by
  constructor
  · intro hR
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
        have hcop' : N.Coprime (N - n) := ((Nat.coprime_self_sub_left hle).mpr hcop.symm).symm
        exact hno n (N - n) hc.1 hc.2 (Nat.add_sub_cancel' hle) hcop hcop'
      rw [this]; simp
    have : R_N N W = 0 := by unfold R_N Rval; simp [ha]
    linarith
  · rintro ⟨p, q, hp, hq, hpq, hcopp, _⟩
    have hpN : p < N := by linarith [hq.pos]
    have hmem : p ∈ (Ω N).filter (fun n => contact N n) := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hpN, hcopp⟩, ?_⟩
      refine ⟨hp, ?_⟩
      have : N - p = q := by omega
      rwa [this]
    have hcard_pos : 0 < rstar N := Finset.card_pos.mpr ⟨p, hmem⟩
    have hO_pos : 0 < (Ω N).card := Finset.card_pos.mpr ⟨p, Finset.mem_filter.mp hmem |>.1⟩
    have hmul := R_mul_card N W hW
    have hr_pos : (0 : ℝ) < rstar N := by exact_mod_cast hcard_pos
    have hO_r : (0 : ℝ) < (Ω N).card := by exact_mod_cast hO_pos
    nlinarith

/-- 第一刀定理 A：K > 0 且单侧 Î⁻_W(N) < 1 ⇒ N = p + q（互素素数对）。 -/
theorem theoremA_slim1 (N W : ℕ) (hW : 0 < W) (hK : 0 < K_N N W) (h : IhatMinus N W < 1) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N ∧ N.Coprime p ∧ N.Coprime q := by
  have hpsi : ψMinus (R_N N W / K_N N W) < 1 :=
    lt_of_le_of_lt (ihatMinus_ge_psiMinus (fun t _ => Pw_nonneg N W t) (fun t _ => adm N W t) hK) h
  have hR_div_nonneg : 0 ≤ R_N N W / K_N N W :=
    div_nonneg (Rval_nonneg (fun t _ => Pw_nonneg N W t) (fun t _ => adm N W t)) hK.le
  have hR_div_pos : 0 < R_N N W / K_N N W := (psiMinus_lt_one_iff hR_div_nonneg).mp hpsi
  have hR_pos : 0 < R_N N W := by
    rw [div_pos_iff_of_pos_right hK] at hR_div_pos; exact hR_div_pos
  exact (R_pos_iff_goldbach N W hW).mp hR_pos

/-- 严格更弱的见证（N = 10, W = 1）：
    真实素数上 N = 10 = 3 + 7 = 7 + 3 有 2 对（预测 1 对），导致原双侧 Î₁(10) = 4 ln 2 > 1 误报，
    而单侧 Î₁⁻(10) = 0 < 1 顺利通过！ -/
theorem witness_N10 : IhatMinus 10 1 = 0 ∧ 1 < Ihat 10 1 := by
  have hΩ : (Ω 10).card = 4 := by decide
  have hS : (slice 10 1 0).card = 4 := by decide
  have hP : ((slice 10 1 0).filter (fun n => n.Prime)).card = 2 := by decide
  have hQ : ((slice 10 1 0).filter (fun n => (10 - n).Prime)).card = 2 := by decide
  have hA : ((slice 10 1 0).filter (fun n => contact 10 n)).card = 2 := by decide
  have hPw : Pw 10 1 0 = 1 := by unfold Pw cnt; rw [hS, hΩ]; norm_num
  have hpw : pw 10 1 0 = 1 / 2 := by unfold pw cnt; rw [hP, hS]; norm_num
  have hqw : qw 10 1 0 = 1 / 2 := by unfold qw cnt; rw [hQ, hS]; norm_num
  have haw : aw 10 1 0 = 1 / 2 := by unfold aw cnt; rw [hA, hS]; norm_num
  have hK : K_N 10 1 = 1 / 4 := by
    unfold K_N Kval; simp [hPw, hpw, hqw]; norm_num
  constructor
  · unfold IhatMinus I_N_minus IvalMinus
    rw [hK]
    simp only [Finset.range_one, Finset.sum_singleton, hPw, hpw, hqw, haw, dMinus]
    norm_num
  · have hlog2 : (1 / 2 : ℝ) < log 2 := by
      have := log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < 1 / 2) (by norm_num : (1 / 2 : ℝ) ≠ 1)
      have hinv : log (1 / 2 : ℝ) = -log 2 := by
        rw [one_div, log_inv]
      linarith
    have hI : I_N 10 1 = log 2 := by
      unfold I_N Ival
      simp only [Finset.range_one, Finset.sum_singleton, hPw, hpw, hqw, haw, D2, klTerm]
      have e1 : (1 / 2 : ℝ) / ((1 / 2 : ℝ) * (1 / 2 : ℝ)) = 2 := by norm_num
      have e2 : (1 - (1 / 2 : ℝ) - (1 / 2 : ℝ) + (1 / 2 : ℝ))
          / ((1 - (1 / 2 : ℝ)) * (1 - (1 / 2 : ℝ))) = 2 := by norm_num
      rw [e1, e2]
      norm_num
      ring
    unfold Ihat
    rw [hI, hK]
    linarith

/-! ## 第二刀：固定 W = 1，拆掉走廊隔板与 K > 0 前提 -/

/-- 第二刀关键事实：对一切 N ≥ 3，单一互素大厅 Ω_N（W = 1）的预测接触率无条件为正！
    证明：取 N − 1 的任一素因子 p，则 p 与 N−p 都在 Ω_N 内且分别贡献一个素数。 -/
theorem K_N_one_pos {N : ℕ} (hN : 3 ≤ N) : 0 < K_N N 1 := by
  obtain ⟨p, hp, hdvd⟩ := Nat.exists_prime_and_dvd (by omega : N - 1 ≠ 1)
  have hpos_sub : 0 < N - 1 := by omega
  have hp_le : p ≤ N - 1 := Nat.le_of_dvd hpos_sub hdvd
  have hp_lt : p < N := by omega
  have hcop_p : N.Coprime p := by
    rw [Nat.coprime_comm, hp.coprime_iff_not_dvd]
    intro hdivN
    have h1 : p ∣ N - (N - 1) := Nat.dvd_sub hdivN hdvd
    have heq : N - (N - 1) = 1 := by omega
    rw [heq] at h1
    exact hp.not_dvd_one h1
  have hcop_q : N.Coprime (N - p) := ((Nat.coprime_self_sub_left hp_lt.le).mpr hcop_p.symm).symm
  have hmem_p : p ∈ (slice N 1 0).filter (fun n => n.Prime) := by
    simp only [slice, Ω, Finset.mem_filter, Finset.mem_range, Nat.mod_one]
    exact ⟨⟨⟨hp_lt, hcop_p⟩, trivial⟩, hp⟩
  have hmem_q : N - p ∈ (slice N 1 0).filter (fun n => (N - n).Prime) := by
    simp only [slice, Ω, Finset.mem_filter, Finset.mem_range, Nat.mod_one]
    have hp_pos : 0 < p := hp.pos
    refine ⟨⟨⟨by omega, hcop_q⟩, trivial⟩, ?_⟩
    have heq : N - (N - p) = p := by omega
    rwa [heq]
  have hmem_S : p ∈ slice N 1 0 := (Finset.mem_filter.mp hmem_p).1
  have hmem_O : p ∈ Ω N := (Finset.mem_filter.mp hmem_S).1
  have hS_pos : (0 : ℝ) < (slice N 1 0).card := by
    exact_mod_cast Finset.card_pos.mpr ⟨p, hmem_S⟩
  have hO_pos : (0 : ℝ) < (Ω N).card := by
    exact_mod_cast Finset.card_pos.mpr ⟨p, hmem_O⟩
  have hP_pos : (0 : ℝ) < ((slice N 1 0).filter (fun n => n.Prime)).card := by
    exact_mod_cast Finset.card_pos.mpr ⟨p, hmem_p⟩
  have hQ_pos : (0 : ℝ) < ((slice N 1 0).filter (fun n => (N - n).Prime)).card := by
    exact_mod_cast Finset.card_pos.mpr ⟨N - p, hmem_q⟩
  unfold K_N Kval
  simp only [Finset.range_one, Finset.sum_singleton]
  unfold Pw pw qw cnt
  positivity

/-- 第二刀定理 A：无需任何 mod W 走廊、也无需额外假设 K > 0，只需 N ≥ 3 与 Î₁⁻(N) < 1！ -/
theorem theoremA_slim2 {N : ℕ} (hN : 3 ≤ N) (h : IhatMinus N 1 < 1) :
    ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N ∧ N.Coprime p ∧ N.Coprime q :=
  theoremA_slim1 N 1 one_pos (K_N_one_pos hN) h

/-- 单侧散度的 χ² 上界：解释为何在 W = 1 下不切奇素数走廊几乎不耗预算。 -/
lemma dMinus_div_le_chi2 {a b : ℝ} (ha : 0 ≤ a) (ha1 : a ≤ 1) (hb : 0 < b) (hb1 : b < 1) :
    dMinus a b / b ≤ (1 - a / b) ^ 2 / (1 - b) := by
  have hcell : ∀ P Q : ℝ, 0 ≤ P → 0 < Q → klTerm P Q ≤ P * (P / Q - 1) := by
    intro P Q hP hQ
    unfold klTerm
    rcases hP.eq_or_lt with h0 | hPpos
    · subst h0; simp
    · exact mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (div_pos hPpos hQ)) hP
  unfold dMinus
  split_ifs with hlt
  · have e1 := hcell a b ha hb
    have e2 := hcell (1 - a) (1 - b) (by linarith) (by linarith)
    have hsum : (a * (a / b - 1) + (1 - a) * ((1 - a) / (1 - b) - 1)) / b
        = (1 - a / b) ^ 2 / (1 - b) := by
      have h1b : (1 - b) ≠ 0 := by linarith
      field_simp
      ring
    unfold dBin
    have hdiv : (klTerm a b + klTerm (1 - a) (1 - b)) / b ≤
        (a * (a / b - 1) + (1 - a) * ((1 - a) / (1 - b) - 1)) / b :=
      div_le_div_of_nonneg_right (by linarith) hb.le
    linarith
  · simp only [zero_div]
    positivity

/-- 预算余量定理：只要实际/预测比值不低于孪生素数常数下界 0.66（< C₂ ≈ 0.66016），
    且单点素数密度 b ≤ 1/10，单侧亏损 Î⁻₁ 严格小于 1/7（实际精确值 ψ(C₂) ≈ 0.0657 < 7%）。 -/
theorem unconditioned_headroom {a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (hb_small : b ≤ 1 / 10)
    (hfloor : (33 / 50 : ℝ) ≤ a / b) (hle : a ≤ b) :
    dMinus a b / b < 1 / 7 := by
  have hb1 : b < 1 := by linarith
  have ha1 : a ≤ 1 := by linarith
  have h1 := dMinus_div_le_chi2 ha ha1 hb hb1
  have hr_le : a / b ≤ 1 := (div_le_one hb).mpr hle
  have hdiff_nn : 0 ≤ 1 - a / b := by linarith
  have hdiff_le : 1 - a / b ≤ 17 / 50 := by linarith
  have hsq : (1 - a / b) ^ 2 ≤ (17 / 50 : ℝ) ^ 2 := by nlinarith
  have hden : (9 / 10 : ℝ) ≤ 1 - b := by linarith
  have h2 : (1 - a / b) ^ 2 / (1 - b) ≤ ((17 / 50 : ℝ) ^ 2) / (9 / 10 : ℝ) := by
    apply div_le_div₀ (by positivity) hsq (by norm_num) hden
  have hnum : ((17 / 50 : ℝ) ^ 2) / (9 / 10 : ℝ) < 1 / 7 := by norm_num
  linarith

/-! ## 第三刀：瘦身层级与等价最小核（难度守恒） -/

/-- 三刀瘦身层级：原双侧 Î₁ < 1 ⇒ 第一刀 Î₁⁻ < 1 ⇒ 最小核 ψ⁻(R/K₁) < 1。 -/
theorem slim_hierarchy {N : ℕ} (hN : 3 ≤ N) :
    (Ihat N 1 < 1 → IhatMinus N 1 < 1) ∧
      (IhatMinus N 1 < 1 → ψMinus (R_N N 1 / K_N N 1) < 1) := by
  refine ⟨fun h => lt_of_le_of_lt (ihatMinus_le_ihat N 1) h, fun h => ?_⟩
  exact lt_of_le_of_lt
    (ihatMinus_ge_psiMinus (fun t _ => Pw_nonneg N 1 t) (fun t _ => adm N 1 t) (K_N_one_pos hN)) h

/-- 第三刀（难度守恒）：最小核 ψ⁻(R/K₁) < 1 与“存在两互素素数 p + q = N”双向等价！ -/
theorem minimal_core_iff_goldbach {N : ℕ} (hN : 3 ≤ N) :
    ψMinus (R_N N 1 / K_N N 1) < 1 ↔
      ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N ∧ N.Coprime p ∧ N.Coprime q := by
  have hK : 0 < K_N N 1 := K_N_one_pos hN
  have hR_nn : 0 ≤ R_N N 1 := Rval_nonneg (fun t _ => Pw_nonneg N 1 t) (fun t _ => adm N 1 t)
  rw [psiMinus_lt_one_iff (div_nonneg hR_nn hK.le), div_pos_iff_of_pos_right hK]
  exact R_pos_iff_goldbach N 1 one_pos

end GoldbachEntropy
