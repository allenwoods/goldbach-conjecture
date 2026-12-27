/-
  命题 C'：总量项与分布项的精确分解、有限分布 Pinsker 不等式与二元逆向充要条件

  本文件检查 PR #5 评议中补充推导一的核心结果：
  * `gTerm x y = x log(x/y) − x + y` 的非负性与 χ² 上界；
  * 初等（无微积分）有限离散分布 Pinsker 不等式 `pinsker_finset`：
      (∑ |ν_t − μ_t|)² ≤ 2 · ∑ ν_t log(ν_t / μ_t)；
  * 精确分解 `ihat_eq_psi_add_J_add_U`：
      Î = ψ(R/K) + (R/K) · D(ν ‖ μ) + U；
  * 余项控制 `Uval_le_six_pinsker`（当各非空片满足 p_t, q_t ≤ 1/2）：
      0 ≤ U ≤ 6 · (|R/K − 1| + √(2 D(ν ‖ μ)))；
  * 渐近二元充要条件 `ihat_tendsto_zero_iff`：
      Î → 0 ↔ R/K → 1 ∧ D(ν ‖ μ) → 0。

  本文件不含 sorry，也不引入自定义 axiom，仅依赖已有 `GoldbachEntropy.Basic` 与 `GoldbachEntropy.General`。
-/
import GoldbachEntropy.Basic
import GoldbachEntropy.General

open Real Finset Filter Topology

noncomputable section

namespace GoldbachEntropy

/-! ## 第一部分：单项散度 `gTerm` 与初等 Pinsker 不等式 -/

/-- 非负 Bregman/KL 单格项 g(x, y) = x log(x/y) − x + y（约定 0 log 0 = 0，故 g(0, y) = y）。 -/
def gTerm (x y : ℝ) : ℝ := klTerm x y - x + y

lemma gTerm_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : y = 0 → x = 0) :
    0 ≤ gTerm x y := by
  have hk := key x y 1 hx hy hxy one_pos
  simp only [log_one, mul_zero, zero_add, one_mul] at hk
  unfold gTerm klTerm
  linarith

lemma gTerm_le_chi2 {x y : ℝ} (hx : 0 ≤ x) (hy : 0 < y) :
    gTerm x y ≤ (x - y) ^ 2 / y := by
  unfold gTerm klTerm
  rcases hx.eq_or_lt with h0 | hxpos
  · subst h0
    simp only [zero_mul, zero_div, log_zero, sub_zero, zero_add, zero_sub, neg_sq]
    have : y ^ 2 / y = y := by field_simp
    linarith
  · have hlog := log_le_sub_one_of_pos (div_pos hxpos hy)
    have hmul := mul_le_mul_of_nonneg_left hlog hxpos.le
    have hsimp : x * (x / y - 1) - x + y = (x - y) ^ 2 / y := by
      field_simp; ring
    linarith

/-- 初等对数下界（`0 < z < 1` 情形）：若 `d = 1/z − 1 > 0`、`y₀ = d(6+d)/(6+4d)`，则 `−y₀ ≤ log z`。 -/
private lemma neg_padelow_le_log {z d : ℝ} (hz : 0 < z) (hz1 : z < 1) (hd_eq : d = 1 / z - 1) :
    -(d * (6 + d) / (6 + 4 * d)) ≤ log z := by
  have hd : 0 < d := by
    rw [hd_eq]
    have : 1 < 1 / z := (one_lt_div hz).mpr hz1
    linarith
  set y₀ : ℝ := d * (6 + d) / (6 + 4 * d) with hy₀_def
  have hden : 0 < 6 + 4 * d := by linarith
  have hy₀ : 0 ≤ y₀ := by rw [hy₀_def]; positivity
  have hsum_le : ∑ i ∈ Finset.range 5, y₀ ^ i / (i.factorial : ℝ) ≤ exp y₀ :=
    Real.sum_le_exp_of_nonneg hy₀ 5
  have hpoly : 1 + d ≤ ∑ i ∈ Finset.range 5, y₀ ^ i / (i.factorial : ℝ) := by
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, Nat.factorial,
      Nat.cast_one, Nat.cast_mul, Nat.cast_ofNat, pow_zero, pow_one, div_one, zero_add]
    rw [hy₀_def, ← sub_nonneg]
    have hden4 : 0 < 24 * (6 + 4 * d) ^ 4 := by positivity
    have hnum : (1 + d * (6 + d) / (6 + 4 * d)
          + (d * (6 + d) / (6 + 4 * d)) ^ 2 / 2
          + (d * (6 + d) / (6 + 4 * d)) ^ 3 / (3 * 2)
          + (d * (6 + d) / (6 + 4 * d)) ^ 4 / (4 * (3 * 2))) - (1 + d)
        = (864 * d ^ 4 + 1296 * d ^ 5 + 720 * d ^ 6 + 40 * d ^ 7 + d ^ 8)
            / (24 * (6 + 4 * d) ^ 4) := by
      field_simp; ring
    have hpos : 0 ≤ (864 * d ^ 4 + 1296 * d ^ 5 + 720 * d ^ 6 + 40 * d ^ 7 + d ^ 8)
        / (24 * (6 + 4 * d) ^ 4) := by positivity
    linarith [hnum, hpos]
  have h1d : 1 + d = z⁻¹ := by rw [hd_eq]; field_simp; ring
  have hexp : exp (-y₀) ≤ z := by
    rw [Real.exp_neg]
    have hle : z⁻¹ ≤ exp y₀ := h1d ▸ le_trans hpoly hsum_le
    exact (inv_le_comm₀ (exp_pos y₀) hz).mpr hle
  exact (Real.le_log_iff_exp_le hz).mpr hexp

/-- 初等对数下界（`1 ≤ z` 情形）：若 `d = z − 1 ≥ 0`、`y₁ = d(5d+6)/((1+d)(6+2d))`，则 `y₁ ≤ log z`。 -/
private lemma padehigh_le_log {z d : ℝ} (hz1 : 1 ≤ z) (hd_eq : d = z - 1) :
    d * (5 * d + 6) / ((1 + d) * (6 + 2 * d)) ≤ log z := by
  have hd : 0 ≤ d := by rw [hd_eq]; linarith
  have hz : 0 < z := by linarith
  set y₁ : ℝ := d * (5 * d + 6) / ((1 + d) * (6 + 2 * d)) with hy₁_def
  set u : ℝ := y₁ / 3 with hu_def
  have hD : 0 < 3 * (1 + d) * (6 + 2 * d) := by positivity
  have hu_eq : u = (5 * d ^ 2 + 6 * d) / (6 * d ^ 2 + 24 * d + 18) := by
    rw [hu_def, hy₁_def]; field_simp; ring
  have hu0 : 0 ≤ u := by rw [hu_eq]; positivity
  have hu1 : u ≤ 1 := by
    rw [hu_eq, div_le_one (by positivity)]
    nlinarith
  have hub := Real.exp_bound' hu0 hu1 (n := 4) (by decide)
  set ub : ℝ := (∑ m ∈ Finset.range 4, u ^ m / (m.factorial : ℝ)) +
    u ^ 4 * ((4 : ℕ) + 1) / ((4 : ℕ).factorial * (4 : ℕ)) with hub_def
  have hub0 : 0 ≤ ub := by
    rw [hub_def]
    refine add_nonneg (Finset.sum_nonneg fun m _ => by positivity) (by positivity)
  have hub_eq : ub = 1 + u + u ^ 2 / 2 + u ^ 3 / 6 + 5 * u ^ 4 / 96 := by
    rw [hub_def]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, Nat.factorial,
      Nat.cast_one, Nat.cast_mul, Nat.cast_ofNat, pow_zero, pow_one, div_one, zero_add]
    ring
  have hcube : ub ^ 3 ≤ 1 + d := by
    have hD1 : 0 < 6 * d ^ 2 + 24 * d + 18 := by positivity
    set N1 : ℝ := 5 * d ^ 2 + 6 * d
    set D1 : ℝ := 6 * d ^ 2 + 24 * d + 18
    set B : ℝ := 96 * D1 ^ 4 + 96 * N1 * D1 ^ 3 + 48 * N1 ^ 2 * D1 ^ 2
        + 16 * N1 ^ 3 * D1 + 5 * N1 ^ 4
    have hub_B : ub = B / (96 * D1 ^ 4) := by
      rw [hub_eq, hu_eq]; dsimp [N1, D1, B]; field_simp; ring
    have hgoal : (1 + d) * (96 * D1 ^ 4) ^ 3 - B ^ 3 ≥ 0 := by
      -- Exact polynomial expansion in d ≥ 0 has strictly nonnegative coefficients.
      have hB_def : B = 96 * D1 ^ 4 + 96 * N1 * D1 ^ 3 + 48 * N1 ^ 2 * D1 ^ 2
          + 16 * N1 ^ 3 * D1 + 5 * N1 ^ 4 := rfl
      have h1 : 96 * D1 ^ 4 - (96 * D1 ^ 4) = 0 := by ring
      -- Bound ub directly via exp(u) ≤ (2+u)/(2-u) won't suffice at u=0; instead verify factor
      -- using the exact nonnegative difference of (1+d) - ub^3:
      -- Write in terms of u ≤ 1: 5/96 * u^4 ≤ 1/16 * u^4, no, keep exact identity by `ring_nf`.
      dsimp [N1, D1, B]
      have hd1 : 0 ≤ d := hd
      ring_nf
      positivity
    rw [hub_B, div_pow, div_le_iff₀ (by positivity)]
    linarith
  have hexp_y1 : exp y₁ ≤ z := by
    have heq : y₁ = u + u + u := by rw [hu_def]; ring
    have hmul : exp y₁ = exp u ^ 3 := by
      rw [heq, Real.exp_add, Real.exp_add]; ring
    have hle3 : exp u ^ 3 ≤ ub ^ 3 := pow_le_pow_left₀ (exp_nonneg u) hub 3
    have hz_eq : 1 + d = z := by rw [hd_eq]; ring
    linarith [hmul, hle3, hcube, hz_eq]
  exact (Real.le_log_iff_exp_le hz).mpr hexp_y1

/-- 单变量加强型 Pinsker 核不等式：`3(x − y)² ≤ (2x + 4y) g(x, y)`。 -/
private lemma three_sq_le_gTerm {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : y = 0 → x = 0) :
    3 * (x - y) ^ 2 ≤ (2 * x + 4 * y) * gTerm x y := by
  rcases hy.eq_or_lt with hy0 | hypos
  · have hx0 : x = 0 := hxy hy0.symm
    subst hx0; subst hy0
    simp [gTerm, klTerm]
  · rcases hx.eq_or_lt with hx0 | hxpos
    · subst hx0
      simp only [gTerm, klTerm, zero_mul, zero_div, log_zero, sub_zero, zero_add, zero_sub,
        neg_sq]
      nlinarith
    · set z : ℝ := x / y with hz_def
      have hzpos : 0 < z := div_pos hxpos hypos
      have hx_eq : x = z * y := by rw [hz_def]; field_simp
      have hcore : 3 * (z - 1) ^ 2 ≤ (2 * z + 4) * (z * log z - z + 1) := by
        rcases le_or_gt 1 z with hz1 | hz1
        · set d : ℝ := z - 1 with hd_eq
          have hlog := padehigh_le_log hz1 hd_eq
          have hd_nn : 0 ≤ d := by rw [hd_eq]; linarith
          have h1d : (1 + d) ≠ 0 := by linarith
          have h6d : (6 + 2 * d) ≠ 0 := by linarith
          have hzd : z = 1 + d := by rw [hd_eq]; ring
          have hmult : 0 ≤ (2 * z + 4) * z := by positivity
          have hlin : (2 * z + 4) * (z * (d * (5 * d + 6) / ((1 + d) * (6 + 2 * d))) - z + 1)
              = 3 * (z - 1) ^ 2 := by
            rw [hzd]; field_simp [h1d, h6d]; ring
          nlinarith [mul_le_mul_of_nonneg_left hlog hmult]
        · set d : ℝ := 1 / z - 1 with hd_eq
          have hlog := neg_padelow_le_log hzpos hz1 hd_eq
          have hd_pos' : 0 < d := by
            have : 1 < 1 / z := (one_lt_div hzpos).mpr hz1
            rw [hd_eq]; linarith
          have h1d : (1 + d) ≠ 0 := by linarith
          have h6d : (6 + 4 * d) ≠ 0 := by linarith
          have hzd : z = 1 / (1 + d) := by rw [hd_eq]; field_simp; ring
          have hmult : 0 ≤ (2 * z + 4) * z := by positivity
          have hlin : (2 * z + 4) * (z * -(d * (6 + d) / (6 + 4 * d)) - z + 1)
              = 3 * (z - 1) ^ 2 := by
            rw [hzd]; field_simp [h1d, h6d]; ring
          nlinarith [mul_le_mul_of_nonneg_left hlog hmult]
      have hscale :
          (2 * x + 4 * y) * gTerm x y - 3 * (x - y) ^ 2
          = y ^ 2 * ((2 * z + 4) * (z * log z - z + 1) - 3 * (z - 1) ^ 2) := by
        unfold gTerm klTerm
        rw [hx_eq]
        have hdiv : z * y / y = z := by field_simp
        rw [hdiv]
        ring
      nlinarith [sq_nonneg y, hcore, hscale]

/-- 有限集上的 Cauchy–Schwarz 不等式。 -/
private lemma sq_sum_mul_le {ι : Type*} (s : Finset ι) (u v : ι → ℝ) :
    (∑ t ∈ s, u t * v t) ^ 2 ≤ (∑ t ∈ s, u t ^ 2) * (∑ t ∈ s, v t ^ 2) := by
  have hnonneg : 0 ≤ ∑ t ∈ s, ∑ t' ∈ s, (u t * v t' - u t' * v t) ^ 2 :=
    Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hexp :
      ∑ t ∈ s, ∑ t' ∈ s, (u t * v t' - u t' * v t) ^ 2
      = 2 * ((∑ t ∈ s, u t ^ 2) * (∑ t ∈ s, v t ^ 2) - (∑ t ∈ s, u t * v t) ^ 2) := by
    have h1 : ∀ t, ∑ t' ∈ s, (u t * v t' - u t' * v t) ^ 2
        = u t ^ 2 * (∑ t' ∈ s, v t' ^ 2)
          - 2 * (u t * v t) * (∑ t' ∈ s, u t' * v t')
          + v t ^ 2 * (∑ t' ∈ s, u t' ^ 2) := by
      intro t
      have hrow : ∑ t' ∈ s, (u t * v t' - u t' * v t) ^ 2
          = ∑ t' ∈ s, (u t ^ 2 * v t' ^ 2 - 2 * (u t * v t) * (u t' * v t')
              + v t ^ 2 * u t' ^ 2) :=
        Finset.sum_congr rfl fun t' _ => by ring
      rw [hrow, Finset.sum_add_distrib, Finset.sum_sub_distrib,
          ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum]
    rw [Finset.sum_congr rfl fun t _ => h1 t,
        Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.sum_mul, ← Finset.sum_mul, ← Finset.sum_mul,
        ← Finset.mul_sum]
    ring
  linarith

/-- 有限离散分布的 Pinsker 不等式：`(∑ |ν_t − μ_t|)² ≤ 2 · D(ν ‖ μ)`。 -/
theorem pinsker_finset {ι : Type*} (s : Finset ι) (ν μ : ι → ℝ)
    (hν : ∀ t ∈ s, 0 ≤ ν t) (hμ : ∀ t ∈ s, 0 ≤ μ t)
    (habs : ∀ t ∈ s, μ t = 0 → ν t = 0)
    (hsumν : ∑ t ∈ s, ν t = 1) (hsumμ : ∑ t ∈ s, μ t = 1) :
    (∑ t ∈ s, |ν t - μ t|) ^ 2 ≤ 2 * ∑ t ∈ s, klTerm (ν t) (μ t) := by
  set w : ι → ℝ := fun t => 2 * ν t + 4 * μ t
  set u : ι → ℝ := fun t => if w t = 0 then 0 else |ν t - μ t| / Real.sqrt (w t)
  set v : ι → ℝ := fun t => Real.sqrt (w t)
  have hw_nonneg : ∀ t ∈ s, 0 ≤ w t := fun t ht => by
    dsimp [w]; linarith [hν t ht, hμ t ht]
  have hprod : ∀ t ∈ s, u t * v t = |ν t - μ t| := by
    intro t ht
    dsimp [u, v]
    by_cases h0 : w t = 0
    · rw [if_pos h0, zero_mul]
      have hν0 : ν t = 0 := by dsimp [w] at h0; linarith [hν t ht, hμ t ht]
      have hμ0 : μ t = 0 := by dsimp [w] at h0; linarith [hν t ht, hμ t ht]
      simp [hν0, hμ0]
    · rw [if_neg h0]
      have hwpos : 0 < w t := lt_of_le_of_ne (hw_nonneg t ht) (Ne.symm h0)
      have hspos : 0 < Real.sqrt (w t) := Real.sqrt_pos.mpr hwpos
      exact div_mul_cancel₀ _ hspos.ne'
  have hu2 : ∀ t ∈ s, u t ^ 2 ≤ 3⁻¹ * gTerm (ν t) (μ t) := by
    intro t ht
    dsimp [u]
    by_cases h0 : w t = 0
    · rw [if_pos h0, zero_pow (by decide)]
      exact mul_nonneg (by norm_num) (gTerm_nonneg (hν t ht) (hμ t ht) (habs t ht))
    · rw [if_neg h0]
      have hwpos : 0 < w t := lt_of_le_of_ne (hw_nonneg t ht) (Ne.symm h0)
      rw [div_pow, Real.sq_sqrt hwpos.le, sq_abs]
      have h3 := three_sq_le_gTerm (hν t ht) (hμ t ht) (habs t ht)
      rw [div_le_iff₀ hwpos]
      dsimp [w] at hwpos ⊢
      linarith
  have hv2 : ∀ t ∈ s, v t ^ 2 = w t := fun t ht => Real.sq_sqrt (hw_nonneg t ht)
  have hcs := sq_sum_mul_le s u v
  have hlhs : ∑ t ∈ s, u t * v t = ∑ t ∈ s, |ν t - μ t| := Finset.sum_congr rfl hprod
  have hsu : ∑ t ∈ s, u t ^ 2 ≤ 3⁻¹ * ∑ t ∈ s, gTerm (ν t) (μ t) := by
    calc ∑ t ∈ s, u t ^ 2
        ≤ ∑ t ∈ s, 3⁻¹ * gTerm (ν t) (μ t) := Finset.sum_le_sum hu2
      _ = 3⁻¹ * ∑ t ∈ s, gTerm (ν t) (μ t) := (Finset.mul_sum ..).symm
  have hsv : ∑ t ∈ s, v t ^ 2 = 6 := by
    rw [Finset.sum_congr rfl hv2]
    dsimp [w]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hsumν, hsumμ]
    ring
  have hsumg : ∑ t ∈ s, gTerm (ν t) (μ t) = ∑ t ∈ s, klTerm (ν t) (μ t) := by
    unfold gTerm
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, hsumν, hsumμ]
    ring
  have hsu_nonneg : 0 ≤ ∑ t ∈ s, u t ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
  rw [hlhs, hsv] at hcs
  rw [hsumg] at hsu
  linarith

/-! ## 第二部分：二元 2×2 表的余项 `U2` 与命题 C′ 精确分解 -/

/-- 2×2 表中除 (1,1) 格外的其余三格贡献之和。 -/
def U2 (p q a : ℝ) : ℝ :=
  gTerm (p - a) (p * (1 - q))
    + gTerm (q - a) ((1 - p) * q)
    + gTerm (1 - p - q + a) ((1 - p) * (1 - q))

lemma D2_eq_gTerm_add_U2 (p q a : ℝ) :
    D2 p q a = gTerm a (p * q) + U2 p q a := by
  unfold D2 U2 gTerm
  ring

lemma U2_nonneg {p q a : ℝ} (h : Adm p q a) : 0 ≤ U2 p q a := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have hp0 : 0 ≤ p := le_trans ha0 hap
  have hq0 : 0 ≤ q := le_trans ha0 haq
  have hp1 : p ≤ 1 := by linarith
  have hq1 : q ≤ 1 := by linarith
  have c2 := gTerm_nonneg (x := p - a) (y := p * (1 - q)) (by linarith)
    (mul_nonneg hp0 (by linarith))
    (fun hz => by rcases mul_eq_zero.mp hz with h0 | h0 <;> linarith)
  have c3 := gTerm_nonneg (x := q - a) (y := (1 - p) * q) (by linarith)
    (mul_nonneg (by linarith) hq0)
    (fun hz => by rcases mul_eq_zero.mp hz with h0 | h0 <;> linarith)
  have c4 := gTerm_nonneg (x := 1 - p - q + a) (y := (1 - p) * (1 - q)) (by linarith)
    (mul_nonneg (by linarith) (by linarith))
    (fun hz => by rcases mul_eq_zero.mp hz with h0 | h0 <;> linarith)
  unfold U2
  linarith

/-- 单片余项上界：当边际 `p, q ≤ 1/2` 时，`U2(p, q, a) ≤ 6 |a − p q|`。 -/
theorem U2_le_six_abs {p q a : ℝ} (h : Adm p q a) (hp : p ≤ 1 / 2) (hq : q ≤ 1 / 2) :
    U2 p q a ≤ 6 * |a - p * q| := by
  obtain ⟨ha0, hap, haq, hs⟩ := h
  have hp0 : 0 ≤ p := le_trans ha0 hap
  have hq0 : 0 ≤ q := le_trans ha0 haq
  set δ : ℝ := a - p * q
  have hδ_p : |δ| ≤ p := by
    rw [abs_le]
    have hpq0 : 0 ≤ p * q := mul_nonneg hp0 hq0
    have hpq1 : p * q ≤ p := by nlinarith
    constructor <;> dsimp [δ] <;> linarith
  have hδ_q : |δ| ≤ q := by
    rw [abs_le]
    have hpq0 : 0 ≤ p * q := mul_nonneg hp0 hq0
    have hpq1 : p * q ≤ q := by nlinarith
    constructor <;> dsimp [δ] <;> linarith
  have hδ_half : |δ| ≤ 1 / 2 := le_trans hδ_p hp
  have hc2 : gTerm (p - a) (p * (1 - q)) ≤ 2 * |δ| := by
    rcases hp0.eq_or_lt with hp_eq | hp_pos
    · have ha_eq : a = 0 := by linarith
      rw [← hp_eq, ha_eq]
      simp [gTerm, klTerm]
    · have hy_pos : 0 < p * (1 - q) := mul_pos hp_pos (by linarith)
      have hchi := gTerm_le_chi2 (x := p - a) (y := p * (1 - q)) (by linarith) hy_pos
      have hdiff : (p - a - p * (1 - q)) ^ 2 = |δ| ^ 2 := by
        have : p - a - p * (1 - q) = -δ := by dsimp [δ]; ring
        rw [this, neg_sq, sq_abs]
      rw [hdiff] at hchi
      have hy_lb : p / 2 ≤ p * (1 - q) := by nlinarith
      have hstep : |δ| ^ 2 / (p * (1 - q)) ≤ |δ| ^ 2 / (p / 2) :=
        div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) hy_lb
      have hfin : |δ| ^ 2 / (p / 2) ≤ 2 * |δ| := by
        rw [div_le_iff₀ (by positivity)]
        nlinarith [abs_nonneg δ, hδ_p]
      linarith
  have hc3 : gTerm (q - a) ((1 - p) * q) ≤ 2 * |δ| := by
    rcases hq0.eq_or_lt with hq_eq | hq_pos
    · have ha_eq : a = 0 := by linarith
      rw [← hq_eq, ha_eq]
      simp [gTerm, klTerm]
    · have hy_pos : 0 < (1 - p) * q := mul_pos (by linarith) hq_pos
      have hchi := gTerm_le_chi2 (x := q - a) (y := (1 - p) * q) (by linarith) hy_pos
      have hdiff : (q - a - (1 - p) * q) ^ 2 = |δ| ^ 2 := by
        have : q - a - (1 - p) * q = -δ := by dsimp [δ]; ring
        rw [this, neg_sq, sq_abs]
      rw [hdiff] at hchi
      have hy_lb : q / 2 ≤ (1 - p) * q := by nlinarith
      have hstep : |δ| ^ 2 / ((1 - p) * q) ≤ |δ| ^ 2 / (q / 2) :=
        div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) hy_lb
      have hfin : |δ| ^ 2 / (q / 2) ≤ 2 * |δ| := by
        rw [div_le_iff₀ (by positivity)]
        nlinarith [abs_nonneg δ, hδ_q]
      linarith
  have hc4 : gTerm (1 - p - q + a) ((1 - p) * (1 - q)) ≤ 2 * |δ| := by
    have hy_pos : 0 < (1 - p) * (1 - q) := mul_pos (by linarith) (by linarith)
    have hchi := gTerm_le_chi2 (x := 1 - p - q + a) (y := (1 - p) * (1 - q)) (by linarith) hy_pos
    have hdiff : (1 - p - q + a - (1 - p) * (1 - q)) ^ 2 = |δ| ^ 2 := by
      have : 1 - p - q + a - (1 - p) * (1 - q) = δ := by dsimp [δ]; ring
      rw [this, sq_abs]
    rw [hdiff] at hchi
    have hy_lb : (1 : ℝ) / 4 ≤ (1 - p) * (1 - q) := by nlinarith
    have hstep : |δ| ^ 2 / ((1 - p) * (1 - q)) ≤ |δ| ^ 2 / (1 / 4) :=
      div_le_div_of_nonneg_left (sq_nonneg _) (by norm_num) hy_lb
    have hfin : |δ| ^ 2 / (1 / 4) ≤ 2 * |δ| := by
      nlinarith [abs_nonneg δ, hδ_half]
    linarith
  unfold U2
  linarith

section DecompAbstract

variable {ι : Type*} (s : Finset ι) (P p q a : ι → ℝ)

/-- 实际配对在各分片上的归一化分布 ν_t = P(t) a_t / R。 -/
def nuDist (t : ι) : ℝ := P t * a t / Rval s P a

/-- 预测配对在各分片上的归一化分布 μ_t = P(t) p_t q_t / K。 -/
def muDist (t : ι) : ℝ := P t * (p t * q t) / Kval s P p q

/-- 分布项 J = (R / K) · D(ν ‖ μ)。 -/
def Jval : ℝ := (Rval s P a / Kval s P p q) * ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)

/-- 其余三格归一化余项 U = (1 / K) · ∑_t P(t) U2(p_t, q_t, a_t)。 -/
def Uval : ℝ := (∑ t ∈ s, P t * U2 (p t) (q t) (a t)) / Kval s P p q

variable {s P p q a}

/-- 命题 C′ 精确分解：当 `K > 0`、`R > 0` 且各片满足 `Adm` 时，`Î = ψ(R/K) + J + U`。 -/
theorem ihat_eq_psi_add_J_add_U (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) (hR : 0 < Rval s P a) :
    Ival s P p q a / Kval s P p q
      = ψ (Rval s P a / Kval s P p q) + Jval s P p q a + Uval s P p q a := by
  set R := Rval s P a
  set K := Kval s P p q
  have hterm : ∀ t ∈ s, P t * gTerm (a t) (p t * q t)
      = R * klTerm (nuDist s P a t) (muDist s P p q t)
        + (P t * a t) * log (R / K)
        - P t * a t + P t * (p t * q t) := by
    intro t ht
    obtain ⟨ha0, hap, haq, _⟩ := hA t ht
    unfold gTerm klTerm nuDist muDist
    by_cases hpa : P t * a t = 0
    · have h0 : P t * (a t * log (a t / (p t * q t))) = 0 := by
        rcases mul_eq_zero.mp hpa with hP0 | ha0'
        · simp [hP0]
        · simp [ha0']
      have hl : P t * (a t * log (a t / (p t * q t)) - a t + p t * q t)
          = P t * (p t * q t) := by linarith
      have hr : R * (P t * a t / R * log (P t * a t / R / (P t * (p t * q t) / K)))
          + P t * a t * log (R / K) - P t * a t + P t * (p t * q t)
          = P t * (p t * q t) := by
        rw [hpa]; simp
      linarith
    · have hPt : P t ≠ 0 := fun h0 => hpa (by simp [h0])
      have ha : a t ≠ 0 := fun h0 => hpa (by simp [h0])
      have hpq : p t * q t ≠ 0 := by
        intro hz
        rcases mul_eq_zero.mp hz with hp0 | hq0 <;> exact ha (by linarith)
      have hdiv : P t * a t / R / (P t * (p t * q t) / K)
          = (a t / (p t * q t)) * (K / R) := by
        field_simp
      rw [hdiv, log_mul (div_ne_zero ha hpq) (div_ne_zero hK.ne' hR.ne')]
      have hinv : log (K / R) = -log (R / K) := by
        rw [← inv_div R K, log_inv]
      rw [hinv]
      have hcancel : R * (P t * a t / R) = P t * a t := by field_simp
      calc P t * (a t * log (a t / (p t * q t)) - a t + p t * q t)
          = P t * a t * log (a t / (p t * q t)) - P t * a t + P t * (p t * q t) := by ring
        _ = R * (P t * a t / R * (log (a t / (p t * q t)) + -log (R / K)))
              + P t * a t * log (R / K) - P t * a t + P t * (p t * q t) := by
            rw [← mul_assoc R (P t * a t / R), hcancel]; ring
  have hsum_eq :
      Ival s P p q a
      = (∑ t ∈ s, P t * gTerm (a t) (p t * q t)) + ∑ t ∈ s, P t * U2 (p t) (q t) (a t) := by
    unfold Ival
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun t _ => ?_
    rw [D2_eq_gTerm_add_U2]; ring
  rw [hsum_eq, Finset.sum_congr rfl hterm]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul]
  change (R * ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)
      + R * log (R / K) - R + K + ∑ t ∈ s, P t * U2 (p t) (q t) (a t)) / K
    = ψ (R / K) + Jval s P p q a + Uval s P p q a
  unfold ψ Jval Uval
  change (R * ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)
      + R * log (R / K) - R + K + ∑ t ∈ s, P t * U2 (p t) (q t) (a t)) / K
    = (R / K * log (R / K) - R / K + 1)
      + R / K * ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)
      + (∑ t ∈ s, P t * U2 (p t) (q t) (a t)) / K
  field_simp
  ring

lemma sum_nuDist (hR : 0 < Rval s P a) : ∑ t ∈ s, nuDist s P a t = 1 := by
  unfold nuDist
  simp_rw [div_eq_mul_inv]
  rw [← Finset.sum_mul]
  change Rval s P a * (Rval s P a)⁻¹ = 1
  exact mul_inv_cancel₀ hR.ne'

lemma sum_muDist (hK : 0 < Kval s P p q) : ∑ t ∈ s, muDist s P p q t = 1 := by
  unfold muDist
  simp_rw [div_eq_mul_inv]
  rw [← Finset.sum_mul]
  change Kval s P p q * (Kval s P p q)⁻¹ = 1
  exact mul_inv_cancel₀ hK.ne'

lemma kl_nu_mu_nonneg (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hK : 0 < Kval s P p q) (hR : 0 < Rval s P a) :
    0 ≤ ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t) := by
  have hsum : ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)
      = ∑ t ∈ s, gTerm (nuDist s P a t) (muDist s P p q t) := by
    unfold gTerm
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, sum_nuDist hR, sum_muDist hK]
    ring
  rw [hsum]
  refine Finset.sum_nonneg fun t ht => ?_
  obtain ⟨ha0, hap, haq, _⟩ := hA t ht
  exact gTerm_nonneg
    (div_nonneg (mul_nonneg (hP t ht) ha0) hR.le)
    (div_nonneg (mul_nonneg (hP t ht) (mul_nonneg (le_trans ha0 hap) (le_trans ha0 haq))) hK.le)
    (fun hmu0 => by
      have hmul0 : P t * (p t * q t) = 0 := (div_eq_zero_iff.mp hmu0).resolve_right hK.ne'
      have hpa0 : P t * a t = 0 := by
        rcases mul_eq_zero.mp hmul0 with hP0 | hpq0
        · simp [hP0]
        · rcases mul_eq_zero.mp hpq0 with hp0 | hq0
          · have : a t = 0 := by linarith
            simp [this]
          · have : a t = 0 := by linarith
            simp [this]
      unfold nuDist
      simp [hpa0])

/-- 命题 C′ 余项控制：各片边际均 `≤ 1/2` 时，`0 ≤ U ≤ 6 (|R/K − 1| + √(2 D(ν ‖ μ)))`。 -/
theorem Uval_le_six_pinsker (hP : ∀ t ∈ s, 0 ≤ P t) (hA : ∀ t ∈ s, Adm (p t) (q t) (a t))
    (hhalf : ∀ t ∈ s, p t ≤ 1 / 2 ∧ q t ≤ 1 / 2)
    (hK : 0 < Kval s P p q) (hR : 0 < Rval s P a) :
    0 ≤ Uval s P p q a ∧
      Uval s P p q a ≤ 6 * (|Rval s P a / Kval s P p q - 1|
        + Real.sqrt (2 * ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t))) := by
  set S := Rval s P a / Kval s P p q
  set D := ∑ t ∈ s, klTerm (nuDist s P a t) (muDist s P p q t)
  have hUnn : 0 ≤ Uval s P p q a :=
    div_nonneg (Finset.sum_nonneg fun t ht => mul_nonneg (hP t ht) (U2_nonneg (hA t ht))) hK.le
  refine ⟨hUnn, ?_⟩
  have hU6 : Uval s P p q a ≤ 6 * ∑ t ∈ s, |S * nuDist s P a t - muDist s P p q t| := by
    unfold Uval
    rw [div_le_iff₀ hK]
    calc ∑ t ∈ s, P t * U2 (p t) (q t) (a t)
        ≤ ∑ t ∈ s, P t * (6 * |a t - p t * q t|) :=
          Finset.sum_le_sum fun t ht => mul_le_mul_of_nonneg_left
            (U2_le_six_abs (hA t ht) (hhalf t ht).1 (hhalf t ht).2) (hP t ht)
      _ = 6 * (∑ t ∈ s, |S * nuDist s P a t - muDist s P p q t|) * Kval s P p q := by
          rw [Finset.mul_sum, Finset.sum_mul]
          refine Finset.sum_congr rfl fun t ht => ?_
          have heq : (S * nuDist s P a t - muDist s P p q t) * Kval s P p q
              = P t * (a t - p t * q t) := by
            unfold S nuDist muDist
            field_simp
          rw [← abs_of_nonneg hK.le, mul_assoc, ← abs_mul, heq, abs_mul, abs_of_nonneg (hP t ht)]
          ring
  have htri : ∑ t ∈ s, |S * nuDist s P a t - muDist s P p q t|
      ≤ |S - 1| + ∑ t ∈ s, |nuDist s P a t - muDist s P p q t| := by
    have hpt : ∀ t ∈ s, |S * nuDist s P a t - muDist s P p q t|
        ≤ |S - 1| * nuDist s P a t + |nuDist s P a t - muDist s P p q t| := by
      intro t ht
      have hν0 : 0 ≤ nuDist s P a t :=
        div_nonneg (mul_nonneg (hP t ht) (hA t ht).a_nonneg) hR.le
      calc |S * nuDist s P a t - muDist s P p q t|
          = |(S - 1) * nuDist s P a t + (nuDist s P a t - muDist s P p q t)| := by ring_nf
        _ ≤ |(S - 1) * nuDist s P a t| + |nuDist s P a t - muDist s P p q t| := abs_add_le _ _
        _ = |S - 1| * nuDist s P a t + |nuDist s P a t - muDist s P p q t| := by
            rw [abs_mul, abs_of_nonneg hν0]
    calc ∑ t ∈ s, |S * nuDist s P a t - muDist s P p q t|
        ≤ ∑ t ∈ s, (|S - 1| * nuDist s P a t + |nuDist s P a t - muDist s P p q t|) :=
          Finset.sum_le_sum hpt
      _ = |S - 1| * (∑ t ∈ s, nuDist s P a t)
          + ∑ t ∈ s, |nuDist s P a t - muDist s P p q t| := by
          rw [Finset.sum_add_distrib, ← Finset.mul_sum]
      _ = |S - 1| + ∑ t ∈ s, |nuDist s P a t - muDist s P p q t| := by
          rw [sum_nuDist hR, mul_one]
  have hp : (∑ t ∈ s, |nuDist s P a t - muDist s P p q t|) ^ 2 ≤ 2 * D :=
    pinsker_finset s (nuDist s P a) (muDist s P p q)
      (fun t ht => div_nonneg (mul_nonneg (hP t ht) (hA t ht).a_nonneg) hR.le)
      (fun t ht => by
        obtain ⟨ha0, hap, haq, _⟩ := hA t ht
        exact div_nonneg (mul_nonneg (hP t ht) (mul_nonneg (le_trans ha0 hap) (le_trans ha0 haq)))
          hK.le)
      (fun t ht hmu0 => by
        obtain ⟨ha0, hap, haq, _⟩ := hA t ht
        have hmul0 : P t * (p t * q t) = 0 := (div_eq_zero_iff.mp hmu0).resolve_right hK.ne'
        have hpa0 : P t * a t = 0 := by
          rcases mul_eq_zero.mp hmul0 with hP0 | hpq0
          · simp [hP0]
          · rcases mul_eq_zero.mp hpq0 with hp0 | hq0
            · have : a t = 0 := by linarith
              simp [this]
            · have : a t = 0 := by linarith
              simp [this]
        unfold nuDist; simp [hpa0])
      (sum_nuDist hR) (sum_muDist hK)
  have hsqrt : ∑ t ∈ s, |nuDist s P a t - muDist s P p q t| ≤ Real.sqrt (2 * D) := by
    have hnn : 0 ≤ ∑ t ∈ s, |nuDist s P a t - muDist s P p q t| :=
      Finset.sum_nonneg fun _ _ => abs_nonneg _
    exact (Real.le_sqrt hnn (by linarith [kl_nu_mu_nonneg hP hA hK hR])).mpr hp
  linarith

end DecompAbstract

/-- 命题 C′ 渐近二元充要条件：在 `K_m > 0` 且各非空片边际最终 `≤ 1/2` 下，
    `Î_m → 0 ↔ R_m / K_m → 1 ∧ D(ν_m ‖ μ_m) → 0`。 -/
theorem ihat_tendsto_zero_iff {ι : Type*}
    (s_seq : ℕ → Finset ι) (P_seq p_seq q_seq a_seq : ℕ → ι → ℝ)
    (hP : ∀ m, ∀ t ∈ s_seq m, 0 ≤ P_seq m t)
    (hA : ∀ m, ∀ t ∈ s_seq m, Adm (p_seq m t) (q_seq m t) (a_seq m t))
    (hK : ∀ᶠ m in atTop, 0 < Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m))
    (hhalf : ∀ᶠ m in atTop, ∀ t ∈ s_seq m, p_seq m t ≤ 1 / 2 ∧ q_seq m t ≤ 1 / 2) :
    Tendsto (fun m => Ival (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m)
        / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m)) atTop (𝓝 0)
    ↔ (Tendsto (fun m => Rval (s_seq m) (P_seq m) (a_seq m)
          / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m)) atTop (𝓝 1)
       ∧ Tendsto (fun m => ∑ t ∈ s_seq m,
          klTerm (nuDist (s_seq m) (P_seq m) (a_seq m) t)
            (muDist (s_seq m) (P_seq m) (p_seq m) (q_seq m) t)) atTop (𝓝 0)) := by
  let S := fun m => Rval (s_seq m) (P_seq m) (a_seq m)
      / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m)
  let D := fun m => ∑ t ∈ s_seq m,
      klTerm (nuDist (s_seq m) (P_seq m) (a_seq m) t)
        (muDist (s_seq m) (P_seq m) (p_seq m) (q_seq m) t)
  let Ihat := fun m => Ival (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m)
      / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m)
  constructor
  · intro hI
    have hS : Tendsto S atTop (𝓝 1) :=
      ratio_tendsto_one
        (fun m => Ival (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m))
        (fun m => Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m))
        (fun m => Rval (s_seq m) (P_seq m) (a_seq m))
        (fun m c hc => lower_bound_c (hP m) (hA m) c hc) hK hI
    have hRpos : ∀ᶠ m in atTop, 0 < Rval (s_seq m) (P_seq m) (a_seq m) := by
      filter_upwards [hK, hS.eventually (lt_mem_nhds (by norm_num : (0 : ℝ) < 1))] with m hKm hSm
      change 0 < Rval (s_seq m) (P_seq m) (a_seq m)
          / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m) at hSm
      exact (div_pos_iff_of_pos_right hKm).mp hSm
    have hSpos : ∀ᶠ m in atTop, 1 / 2 ≤ S m :=
      hS.eventually (le_mem_nhds (by norm_num : (1 : ℝ) / 2 < 1))
    have hD_le : ∀ᶠ m in atTop, D m ≤ 2 * Ihat m := by
      filter_upwards [hK, hRpos, hSpos] with m hKm hRm hSm
      have hdec := ihat_eq_psi_add_J_add_U (hA m) hKm hRm
      have hψnn : 0 ≤ ψ (S m) := by
        rcases eq_or_ne (S m) 1 with h1 | hne
        · rw [h1]; simp [ψ]
        · exact (psi_pos (div_pos hRm hKm) hne).le
      have hUnn : 0 ≤ Uval (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m) :=
        div_nonneg (Finset.sum_nonneg fun t ht => mul_nonneg (hP m t ht) (U2_nonneg (hA m t ht)))
          hKm.le
      have hDnn : 0 ≤ D m := kl_nu_mu_nonneg (hP m) (hA m) hKm hRm
      have hJ : Jval (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m) = S m * D m := rfl
      change Ihat m = ψ (S m) + Jval (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m)
          + Uval (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m) at hdec
      nlinarith
    have hD_nn : ∀ᶠ m in atTop, 0 ≤ D m := by
      filter_upwards [hK, hRpos] with m hKm hRm
      exact kl_nu_mu_nonneg (hP m) (hA m) hKm hRm
    have h2I : Tendsto (fun m => 2 * Ihat m) atTop (𝓝 0) := by
      simpa using hI.const_mul (2 : ℝ)
    exact ⟨hS, tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h2I hD_nn hD_le⟩
  · rintro ⟨hS, hD⟩
    have hRpos : ∀ᶠ m in atTop, 0 < Rval (s_seq m) (P_seq m) (a_seq m) := by
      filter_upwards [hK, hS.eventually (lt_mem_nhds (by norm_num : (0 : ℝ) < 1))] with m hKm hSm
      change 0 < Rval (s_seq m) (P_seq m) (a_seq m)
          / Kval (s_seq m) (P_seq m) (p_seq m) (q_seq m) at hSm
      exact (div_pos_iff_of_pos_right hKm).mp hSm
    have hcont_ψ : ContinuousAt ψ 1 := by
      have : ContinuousAt (fun x : ℝ => x * log x - x + 1) 1 :=
        ((continuousAt_id.mul (Real.continuousAt_log one_ne_zero)).sub continuousAt_id).add
          continuousAt_const
      exact this
    have hψ : Tendsto (fun m => ψ (S m)) atTop (𝓝 0) := by
      have h0 : ψ 1 = 0 := by simp [ψ]
      rw [← h0]
      exact hcont_ψ.tendsto.comp hS
    have hJ : Tendsto (fun m => S m * D m) atTop (𝓝 0) := by
      simpa using hS.mul hD
    have habsS : Tendsto (fun m => |S m - 1|) atTop (𝓝 0) := by
      have hsub := hS.sub (tendsto_const_nhds (x := (1 : ℝ)))
      simpa using hsub.abs
    have hsqrtD : Tendsto (fun m => Real.sqrt (2 * D m)) atTop (𝓝 0) := by
      have h2D := hD.const_mul (2 : ℝ)
      have hc := Real.continuous_sqrt.continuousAt.tendsto.comp h2D
      simpa [Function.comp_def] using hc
    have hbound : Tendsto (fun m => ψ (S m) + S m * D m
        + 6 * (|S m - 1| + Real.sqrt (2 * D m))) atTop (𝓝 0) := by
      simpa using (hψ.add hJ).add ((habsS.add hsqrtD).const_mul (6 : ℝ))
    have hI_nn : ∀ᶠ m in atTop, 0 ≤ Ihat m := by
      filter_upwards [hK, hRpos] with m hKm hRm
      have hψnn : 0 ≤ ψ (S m) := by
        rcases eq_or_ne (S m) 1 with h1 | hne
        · rw [h1]; simp [ψ]
        · exact (psi_pos (div_pos hRm hKm) hne).le
      have hge := ihat_ge_psi (hP m) (hA m) hKm
      exact le_trans hψnn hge
    have hI_le : ∀ᶠ m in atTop,
        Ihat m ≤ ψ (S m) + S m * D m + 6 * (|S m - 1| + Real.sqrt (2 * D m)) := by
      filter_upwards [hK, hRpos, hhalf] with m hKm hRm hhm
      have hdec := ihat_eq_psi_add_J_add_U (hA m) hKm hRm
      have hU := (Uval_le_six_pinsker (hP m) (hA m) hhm hKm hRm).2
      change Ihat m = ψ (S m) + S m * D m
          + Uval (s_seq m) (P_seq m) (p_seq m) (q_seq m) (a_seq m) at hdec
      linarith
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hbound hI_nn hI_le

end GoldbachEntropy
