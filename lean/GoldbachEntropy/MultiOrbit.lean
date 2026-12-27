/-
  附录 I：剩余熵几何框架的多轨道 Siegel 零点双抵消、碰撞熵转移与三重表出

  本文件不含 sorry，也不引入自定义 axiom，仅依赖已有 `GoldbachEntropy.Decomp`。
  包含：
  * `crt_unit_slice_sum`：中国剩余定理单位群切片分解；
  * `addPhase_mul_reflect`：反射配对下加性相位乘积的轨道无关性；
  * `realChar_mul_reflect`：W ∣ N 时实二次特征乘积的轨道无关性；
  * `multiOrbit_double_cancel` / `multiOrbit_triple_cancel`：
      零均值对比下 1×1 主项与 β×β Siegel 平方项精确双抵消，以及三项全抵消推论；
  * `kl_ideal_empirical_bridge`：理想均匀参照与经验边际参照之间的 KL 桥接界；
  * `multiOrbit_J_sandwich` / `mod5_J_sandwich`：
      多轨道均匀参照 χ² 上界与模 5 双通道 Pinsker–χ² 夹逼；
  * `holder_renyi_transfer`：基于 Chebyshev 归纳的初等 2h 阶 Hölder–Rényi 碰撞熵转移界；
  * `baseEval_eq_iff` / `noCarry_digit_sums_eq`：b 进制无进位数字和唯一性；
  * `reflection_bhattacharyya_id`：反射奇投影与 Bhattacharyya / 半阶 Rényi 重叠恒等式；
  * `primeCoord_expansion_kl`：素数坐标扩维的精确 KL 散度 −log(1 − q)；
  * `anomaly_propagation_contradiction`：邻域均值与中心偏差的 Markov 传播矛盾。
-/
import GoldbachEntropy.Decomp

open Real Finset

noncomputable section

namespace GoldbachEntropy

/-! ## 第一部分：CRT 分解、加性相位与二次特征双抵消 -/

/-- 加性特征相位 `e(x) = exp(2πi x)`。 -/
def ePhase (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

lemma ePhase_add_int (x : ℝ) (k : ℤ) : ePhase (x + k) = ePhase x := by
  unfold ePhase
  have h1 : (2 : ℂ) * ↑Real.pi * Complex.I * ↑(x + (k : ℝ))
      = 2 * ↑Real.pi * Complex.I * ↑x + ↑k * (2 * ↑Real.pi * Complex.I) := by
    push_cast; ring
  rw [h1, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

/-- 反射配对 `t + t' ≡ N (mod W)` 下，加性相位之积与轨道 `t` 无关。 -/
theorem addPhase_mul_reflect {W t t' N : ℕ} (hW : 0 < W) (B : ℤ)
    (hmod : (t + t') % W = N % W) :
    ePhase ((B : ℝ) * t / W) * ePhase ((B : ℝ) * t' / W)
      = ePhase ((B : ℝ) * N / W) := by
  have hW0 : (W : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hW.ne'
  set k : ℤ := (((t + t') / W : ℕ) : ℤ) - ((N / W : ℕ) : ℤ)
  have hk : (t : ℝ) + (t' : ℝ) = (N : ℝ) + (W : ℝ) * (k : ℝ) := by
    have h1 : (W : ℝ) * (((t + t') / W : ℕ) : ℝ) + (((t + t') % W : ℕ) : ℝ)
        = ((t + t' : ℕ) : ℝ) := by exact_mod_cast Nat.div_add_mod (t + t') W
    have h2 : (W : ℝ) * ((N / W : ℕ) : ℝ) + ((N % W : ℕ) : ℝ)
        = (N : ℝ) := by exact_mod_cast Nat.div_add_mod N W
    have hm : (((t + t') % W : ℕ) : ℝ) = ((N % W : ℕ) : ℝ) := by exact_mod_cast hmod
    have hk_def : (k : ℝ) = (((t + t') / W : ℕ) : ℝ) - ((N / W : ℕ) : ℝ) := by
      dsimp [k]; push_cast; rfl
    push_cast at h1
    rw [hk_def]
    linarith [h1, h2, hm]
  have hsum : (B : ℝ) * t / W + (B : ℝ) * t' / W
      = (B : ℝ) * N / W + ((B * k : ℤ) : ℝ) := by
    push_cast; field_simp [hW0]; rw [hk]
  unfold ePhase
  rw [← Complex.exp_add]
  have harg : 2 * ↑Real.pi * Complex.I * ↑((B : ℝ) * ↑t / ↑W) +
      2 * ↑Real.pi * Complex.I * ↑((B : ℝ) * ↑t' / ↑W) =
      2 * ↑Real.pi * Complex.I * ↑((B : ℝ) * ↑N / ↑W + ((B * k : ℤ) : ℝ)) := by
    rw [← hsum]; push_cast; ring
  rw [harg]
  exact ePhase_add_int ((B : ℝ) * N / W) (B * k)

/-- 中国剩余定理单位群切片分解：`gcd(W, d) = 1` 且 `gcd(t, W) = 1` 时，
    模 `W·d` 单位群中落在 `u ≡ t (mod W)` 切片上的乘积和精确分解。 -/
theorem crt_unit_slice_sum {W d t : ℕ} (hW : 0 < W) (hd : 0 < d) (hcop : W.Coprime d)
    (ht : t < W) (htcop : W.Coprime t) (fW fd : ℕ → ℂ) :
    ∑ u ∈ (range (W * d)).filter (fun u => (W * d).Coprime u ∧ u % W = t),
      fW (u % W) * fd (u % d)
    = fW t * ∑ v ∈ (range d).filter (fun v => d.Coprime v), fd v := by
  rw [Finset.mul_sum]
  refine Finset.sum_bij (fun u _ => u % d) ?_ ?_ ?_ ?_
  · intro u hu
    simp only [mem_filter, mem_range, Nat.coprime_mul_iff_left] at hu ⊢
    refine ⟨Nat.mod_lt u hd, ?_⟩
    have hg : d.gcd u = 1 := hu.2.1.2
    rw [Nat.Coprime, Nat.gcd_comm, ← Nat.gcd_rec, hg]
  · intro u₁ hu₁ u₂ hu₂ hmod_d
    simp only [mem_filter, mem_range] at hu₁ hu₂
    have hmodW : u₁ ≡ u₂ [MOD W] := by simp [Nat.ModEq, hu₁.2.2, hu₂.2.2]
    have hmodd : u₁ ≡ u₂ [MOD d] := hmod_d
    have hmodWd : u₁ ≡ u₂ [MOD (W * d)] :=
      (Nat.modEq_and_modEq_iff_modEq_mul hcop).mp ⟨hmodW, hmodd⟩
    rw [Nat.ModEq, Nat.mod_eq_of_lt hu₁.1, Nat.mod_eq_of_lt hu₂.1] at hmodWd
    exact hmodWd
  · intro v hv
    simp only [mem_filter, mem_range] at hv
    obtain ⟨k, hkW, hkd⟩ := Nat.chineseRemainder hcop t v
    refine ⟨k % (W * d), ?_, ?_⟩
    · simp only [mem_filter, mem_range, Nat.coprime_mul_iff_left]
      have hlt : k % (W * d) < W * d := Nat.mod_lt k (Nat.mul_pos hW hd)
      have hremW : (k % (W * d)) % W = t := by
        rw [Nat.mod_mul_right_mod]; exact Eq.trans hkW (Nat.mod_eq_of_lt ht)
      have hremd : (k % (W * d)) % d = v := by
        rw [mul_comm W d, Nat.mod_mul_right_mod]; exact Eq.trans hkd (Nat.mod_eq_of_lt hv.1)
      have hcopW : W.Coprime (k % (W * d)) := by
        rw [Nat.Coprime, Nat.gcd_rec W (k % (W * d)), hremW, Nat.gcd_comm]; exact htcop
      have hcopd : d.Coprime (k % (W * d)) := by
        rw [Nat.Coprime, Nat.gcd_rec d (k % (W * d)), hremd, Nat.gcd_comm]; exact hv.2
      exact ⟨hlt, ⟨hcopW, hcopd⟩, hremW⟩
    · rw [mul_comm W d, Nat.mod_mul_right_mod]; exact Eq.trans hkd (Nat.mod_eq_of_lt hv.1)
  · intro u hu
    simp only [mem_filter] at hu
    rw [hu.2.2]

/-- 当 `W ∣ N`（即 `(N : ZMod W) = 0`）时，实二次特征在反射配对上的乘积恒等于 `ψ(-1)`。 -/
theorem realChar_mul_reflect {W : ℕ} (N : ℕ) (hdiv : (N : ZMod W) = 0)
    (ψ : ZMod W → ℂ) (ψ_mul : ∀ x y, ψ (x * y) = ψ x * ψ y)
    (t : ZMod W) (hsq : ψ t ^ 2 = 1) :
    ψ t * ψ ((N : ZMod W) - t) = ψ (-1) := by
  have hneg : (N : ZMod W) - t = (-1) * t := by rw [hdiv]; ring
  rw [hneg, ψ_mul]
  calc ψ t * (ψ (-1) * ψ t) = ψ (-1) * (ψ t ^ 2) := by ring
    _ = ψ (-1) := by rw [hsq, mul_one]

/-- 多轨道双抵消恒等式：在零均值对比 `∑ c_t = 0` 下，
    `1×1` 主项与 `β×β` Siegel 平方项同时精确抵消，仅留下含 `1 + εψ` 的交叉项。 -/
theorem multiOrbit_double_cancel {ι : Type*} (G : Finset ι) (σ : ι → ι)
    (c : ι → ℝ) (hmean : ∑ t ∈ G, c t = 0)
    (C D ωN εψ V1 Vb : ℂ) (ω ψ : ι → ℂ)
    (hω : ∀ t ∈ G, ω t * ω (σ t) = ωN)
    (hψ : ∀ t ∈ G, ψ t * ψ (σ t) = εψ)
    (hsq : ∀ t ∈ G, ψ t ^ 2 = 1) :
    ∑ t ∈ G, (c t : ℂ) * (((C * ω t) * V1 - (D * ψ t * ω t) * Vb) *
        ((C * ω (σ t)) * V1 - (D * ψ (σ t) * ω (σ t)) * Vb))
    = -(C * D * ωN * (1 + εψ) * V1 * Vb) * ∑ t ∈ G, (c t : ℂ) * ψ t := by
  have hmeanC : ∑ t ∈ G, (c t : ℂ) = 0 := by exact_mod_cast hmean
  have hterm : ∀ t ∈ G,
      (c t : ℂ) * (((C * ω t) * V1 - (D * ψ t * ω t) * Vb) *
        ((C * ω (σ t)) * V1 - (D * ψ (σ t) * ω (σ t)) * Vb))
      = (c t : ℂ) * (C ^ 2 * ωN * V1 ^ 2 + D ^ 2 * εψ * ωN * Vb ^ 2)
        - (C * D * ωN * (1 + εψ) * V1 * Vb) * ((c t : ℂ) * ψ t) := by
    intro t ht
    have hψσ : ψ (σ t) = εψ * ψ t := by
      calc ψ (σ t) = ψ t ^ 2 * ψ (σ t) := by rw [hsq t ht, one_mul]
        _ = ψ t * (ψ t * ψ (σ t)) := by ring
        _ = εψ * ψ t := by rw [hψ t ht]; ring
    calc (c t : ℂ) * (((C * ω t) * V1 - (D * ψ t * ω t) * Vb) *
            ((C * ω (σ t)) * V1 - (D * ψ (σ t) * ω (σ t)) * Vb))
        = (c t : ℂ) * (C ^ 2 * (ω t * ω (σ t)) * V1 ^ 2
            + D ^ 2 * (ψ t * ψ (σ t)) * (ω t * ω (σ t)) * Vb ^ 2
            - C * D * (ω t * ω (σ t)) * V1 * Vb * (ψ t + ψ (σ t))) := by ring
      _ = (c t : ℂ) * (C ^ 2 * ωN * V1 ^ 2 + D ^ 2 * εψ * ωN * Vb ^ 2
            - C * D * ωN * V1 * Vb * (ψ t + εψ * ψ t)) := by
          rw [hω t ht, hψ t ht, hψσ]
      _ = (c t : ℂ) * (C ^ 2 * ωN * V1 ^ 2 + D ^ 2 * εψ * ωN * Vb ^ 2)
            - (C * D * ωN * (1 + εψ) * V1 * Vb) * ((c t : ℂ) * ψ t) := by ring
  rw [Finset.sum_congr rfl hterm, Finset.sum_sub_distrib, ← Finset.sum_mul, hmeanC,
    zero_mul, zero_sub, ← Finset.mul_sum]
  ring

/-- 三项全抵消推论：当 `εψ = -1`（如 `W = 6, 14` 的奇特征）或 `ψ` 在好片上为常数（如 `gcd(r, W/2) = 1`）时，
    `1×1`、`1×β`、`β×β` 三项全部精确归零。 -/
theorem multiOrbit_triple_cancel {ι : Type*} (G : Finset ι) (σ : ι → ι)
    (c : ι → ℝ) (hmean : ∑ t ∈ G, c t = 0)
    (C D ωN εψ V1 Vb : ℂ) (ω ψ : ι → ℂ)
    (hω : ∀ t ∈ G, ω t * ω (σ t) = ωN)
    (hψ : ∀ t ∈ G, ψ t * ψ (σ t) = εψ)
    (hsq : ∀ t ∈ G, ψ t ^ 2 = 1)
    (hkill : εψ = -1 ∨ ∃ ψ0 : ℂ, ∀ t ∈ G, ψ t = ψ0) :
    ∑ t ∈ G, (c t : ℂ) * (((C * ω t) * V1 - (D * ψ t * ω t) * Vb) *
        ((C * ω (σ t)) * V1 - (D * ψ (σ t) * ω (σ t)) * Vb)) = 0 := by
  rw [multiOrbit_double_cancel G σ c hmean C D ωN εψ V1 Vb ω ψ hω hψ hsq]
  rcases hkill with hneg | ⟨ψ0, hconst⟩
  · rw [hneg]; ring
  · have hmeanC : ∑ t ∈ G, (c t : ℂ) = 0 := by exact_mod_cast hmean
    have hsum : ∑ t ∈ G, (c t : ℂ) * ψ t = 0 := by
      rw [Finset.sum_congr rfl fun t ht => by rw [hconst t ht], ← Finset.sum_mul, hmeanC, zero_mul]
    rw [hsum, mul_zero]

/-! ## 第二部分：理想参照桥接、Pinsker–χ² 夹逼 -/

/-- 理想均匀参照 `1/|G|` 与经验边际参照 `μ` 之间的 KL 桥接界。 -/
theorem kl_ideal_empirical_bridge {ι : Type*} (G : Finset ι) (ν μ : ι → ℝ) {δ : ℝ}
    (hG : G.Nonempty)
    (hν : ∀ t ∈ G, 0 ≤ ν t) (hνsum : ∑ t ∈ G, ν t = 1)
    (hμ : ∀ t ∈ G, 0 < μ t)
    (hδ : ∀ t ∈ G, |log ((G.card : ℝ) * μ t)| ≤ δ) :
    |(∑ t ∈ G, klTerm (ν t) (μ t)) - (∑ t ∈ G, klTerm (ν t) (1 / (G.card : ℝ)))| ≤ δ := by
  have hcard : 0 < (G.card : ℝ) := Nat.cast_pos.mpr hG.card_pos
  have hdiff :
      (∑ t ∈ G, klTerm (ν t) (μ t)) - (∑ t ∈ G, klTerm (ν t) (1 / (G.card : ℝ)))
      = ∑ t ∈ G, -(ν t * log ((G.card : ℝ) * μ t)) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun t ht => ?_
    unfold klTerm
    rcases (hν t ht).eq_or_lt with h0 | hpos
    · rw [← h0]; simp
    · have hμt : 0 < μ t := hμ t ht
      have hdiv1 : log (ν t / μ t) = log (ν t) - log (μ t) :=
        Real.log_div hpos.ne' hμt.ne'
      have hdiv2 : log (ν t / (1 / (G.card : ℝ))) = log (ν t) + log (G.card : ℝ) := by
        rw [div_div_eq_mul_div, div_one, Real.log_mul hpos.ne' hcard.ne']
      have hmul : log ((G.card : ℝ) * μ t) = log (G.card : ℝ) + log (μ t) :=
        Real.log_mul hcard.ne' hμt.ne'
      rw [hdiv1, hdiv2, hmul]; ring
  rw [hdiff]
  calc |∑ t ∈ G, -(ν t * log ((G.card : ℝ) * μ t))|
      ≤ ∑ t ∈ G, |-(ν t * log ((G.card : ℝ) * μ t))| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ t ∈ G, ν t * |log ((G.card : ℝ) * μ t)| := by
        refine Finset.sum_congr rfl fun t ht => ?_
        rw [abs_neg, abs_mul, abs_of_nonneg (hν t ht)]
    _ ≤ ∑ t ∈ G, ν t * δ := by
        refine Finset.sum_le_sum fun t ht => mul_le_mul_of_nonneg_left (hδ t ht) (hν t ht)
    _ = δ := by rw [← Finset.sum_mul, hνsum, one_mul]

/-- 多轨道均匀参照分布熵的非负性与 `χ²` 上界。 -/
theorem multiOrbit_J_sandwich {ι : Type*} (G : Finset ι) (r : ι → ℝ) {T M : ℝ}
    (hG : G.Nonempty) (hT : 0 < T) (hM : 0 < M)
    (hr : ∀ t ∈ G, 0 ≤ r t) (hrsum : ∑ t ∈ G, r t = T) :
    let Jeq := (T / M) * ∑ t ∈ G, klTerm (r t / T) (1 / (G.card : ℝ))
    0 ≤ Jeq ∧ Jeq ≤ ((G.card : ℝ) / (M * T)) * ∑ t ∈ G, (r t - T / (G.card : ℝ)) ^ 2 := by
  intro Jeq
  have hcard : 0 < (G.card : ℝ) := Nat.cast_pos.mpr hG.card_pos
  have hu : 0 < (1 / (G.card : ℝ)) := div_pos one_pos hcard
  have hsum_eq : ∑ t ∈ G, klTerm (r t / T) (1 / (G.card : ℝ))
      = ∑ t ∈ G, gTerm (r t / T) (1 / (G.card : ℝ)) := by
    unfold gTerm
    have h1 : ∑ t ∈ G, r t / T = 1 := by
      simp only [div_eq_mul_inv, ← Finset.sum_mul]; rw [hrsum, mul_inv_cancel₀ hT.ne']
    have h2 : ∑ _t ∈ G, (1 / (G.card : ℝ)) = 1 := by
      simp [Finset.sum_const, nsmul_eq_mul, hcard.ne']
    calc ∑ t ∈ G, klTerm (r t / T) (1 / (G.card : ℝ))
        = (∑ t ∈ G, klTerm (r t / T) (1 / (G.card : ℝ))) - 1 + 1 := by ring
      _ = (∑ t ∈ G, klTerm (r t / T) (1 / (G.card : ℝ)))
          - (∑ t ∈ G, r t / T) + (∑ _t ∈ G, (1 / (G.card : ℝ))) := by rw [h1, h2]
      _ = ∑ t ∈ G, (klTerm (r t / T) (1 / (G.card : ℝ)) - r t / T + 1 / (G.card : ℝ)) := by
          rw [Finset.sum_add_distrib, Finset.sum_sub_distrib]
  have hnonneg : 0 ≤ ∑ t ∈ G, gTerm (r t / T) (1 / (G.card : ℝ)) :=
    Finset.sum_nonneg fun t ht =>
      gTerm_nonneg (div_nonneg (hr t ht) hT.le) hu.le (fun h => absurd h hu.ne')
  have hchi : ∑ t ∈ G, gTerm (r t / T) (1 / (G.card : ℝ))
      ≤ ∑ t ∈ G, (r t / T - 1 / (G.card : ℝ)) ^ 2 / (1 / (G.card : ℝ)) :=
    Finset.sum_le_sum fun t ht => gTerm_le_chi2 (div_nonneg (hr t ht) hT.le) hu
  constructor
  · exact mul_nonneg (div_nonneg hT.le hM.le) (hsum_eq ▸ hnonneg)
  · have hscale : (T / M) * ∑ t ∈ G, (r t / T - 1 / (G.card : ℝ)) ^ 2 / (1 / (G.card : ℝ))
        = ((G.card : ℝ) / (M * T)) * ∑ t ∈ G, (r t - T / (G.card : ℝ)) ^ 2 := by
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      have hT0 := hT.ne'; have hM0 := hM.ne'; have hc0 := hcard.ne'
      field_simp [hT0, hM0, hc0]
    have hmul := mul_le_mul_of_nonneg_left hchi (div_nonneg hT.le hM.le)
    rw [← hsum_eq] at hmul
    exact le_trans hmul (le_of_eq hscale)

/-- 模 5 双通道 `J_5` 的 Pinsker–χ² 双向夹逼（PR #6 / PR #7 §1）。 -/
theorem mod5_J_sandwich {A B M : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B) (hT : 0 < A + B) (hM : 0 < M) :
    let T := A + B
    let Δ := A - B
    let J2 := (T / M) * (klTerm (A / T) (1 / 2) + klTerm (B / T) (1 / 2))
    Δ ^ 2 / (2 * M * T) ≤ J2 ∧ J2 ≤ Δ ^ 2 / (M * T) ∧ Δ ^ 2 / (M * T) ≤ |Δ| / M := by
  intro T Δ J2
  let ν : Fin 2 → ℝ := ![A / T, B / T]
  let μ : Fin 2 → ℝ := ![1 / 2, 1 / 2]
  have hν : ∀ i ∈ (Finset.univ : Finset (Fin 2)), 0 ≤ ν i := by
    intro i _; fin_cases i <;> dsimp [ν] <;> positivity
  have hμ : ∀ i ∈ (Finset.univ : Finset (Fin 2)), 0 ≤ μ i := by
    intro i _; fin_cases i <;> dsimp [μ] <;> norm_num
  have hνsum : ∑ i : Fin 2, ν i = 1 := by
    rw [Fin.sum_univ_two]; dsimp [ν, T]; field_simp [hT.ne']
  have hμsum : ∑ i : Fin 2, μ i = 1 := by
    rw [Fin.sum_univ_two]; dsimp [μ]; norm_num
  have hμ0 : ∀ i ∈ (Finset.univ : Finset (Fin 2)), μ i = 0 → ν i = 0 := by
    intro i _ h; fin_cases i <;> dsimp [μ] at h <;> norm_num at h
  have hpinsker := pinsker_finset (Finset.univ : Finset (Fin 2)) ν μ hν hμ hμ0 hνsum hμsum
  have hl1 : ∑ i : Fin 2, |ν i - μ i| = |Δ| / T := by
    rw [Fin.sum_univ_two]; dsimp [ν, μ]
    have h1 : A / T - 1 / 2 = Δ / (2 * T) := by dsimp [T, Δ]; field_simp [hT.ne']; ring
    have h2 : B / T - 1 / 2 = -(Δ / (2 * T)) := by dsimp [T, Δ]; field_simp [hT.ne']; ring
    rw [h1, h2, abs_neg, abs_div, abs_of_pos (by linarith : 0 < 2 * T)]
    ring
  have hkl : ∑ i : Fin 2, klTerm (ν i) (μ i) = klTerm (A / T) (1 / 2) + klTerm (B / T) (1 / 2) := by
    rw [Fin.sum_univ_two]; rfl
  rw [hl1, hkl] at hpinsker
  have hlo : Δ ^ 2 / (2 * M * T) ≤ J2 := by
    have hsq : (|Δ| / T) ^ 2 = Δ ^ 2 / T ^ 2 := by rw [div_pow, sq_abs]
    rw [hsq] at hpinsker
    have h1 : Δ ^ 2 / (2 * T ^ 2) ≤ klTerm (A / T) (1 / 2) + klTerm (B / T) (1 / 2) := by
      have : 0 < (2 : ℝ) := by norm_num
      linarith [hpinsker, (by field_simp [hT.ne'] : Δ ^ 2 / (2 * T ^ 2) = (Δ ^ 2 / T ^ 2) / 2)]
    have hmul := mul_le_mul_of_nonneg_left h1 (div_nonneg hT.le hM.le)
    have hsimp : (T / M) * (Δ ^ 2 / (2 * T ^ 2)) = Δ ^ 2 / (2 * M * T) := by
      field_simp [hT.ne', hM.ne']
    linarith [hmul, hsimp]
  have hhi1 : J2 ≤ Δ ^ 2 / (M * T) := by
    let r : Fin 2 → ℝ := ![A, B]
    have hr : ∀ i ∈ (Finset.univ : Finset (Fin 2)), 0 ≤ r i := by
      intro i _; fin_cases i <;> dsimp [r] <;> assumption
    have hrsum : ∑ i : Fin 2, r i = T := by rw [Fin.sum_univ_two]; rfl
    have hsand := (multiOrbit_J_sandwich (Finset.univ : Finset (Fin 2)) r
      ⟨0, Finset.mem_univ _⟩ hT hM hr hrsum).2
    have hcard : ((Finset.univ : Finset (Fin 2)).card : ℝ) = 2 := by simp
    rw [hcard] at hsand
    have hlhs : (T / M) * ∑ i : Fin 2, klTerm (r i / T) (1 / 2) = J2 := by
      rw [Fin.sum_univ_two]; rfl
    have hrhs : (2 / (M * T)) * ∑ i : Fin 2, (r i - T / 2) ^ 2 = Δ ^ 2 / (M * T) := by
      rw [Fin.sum_univ_two]; dsimp [r, T, Δ]; field_simp [hT.ne', hM.ne']; ring
    rw [hlhs, hrhs] at hsand
    exact hsand
  have hhi2 : Δ ^ 2 / (M * T) ≤ |Δ| / M := by
    have habs : |Δ| ≤ T := by
      rw [abs_le]; constructor <;> dsimp [T, Δ] <;> linarith
    have hsq : Δ ^ 2 ≤ |Δ| * T := by
      rw [← sq_abs Δ, sq]
      exact mul_le_mul_of_nonneg_left habs (abs_nonneg Δ)
    rw [div_le_div_iff₀ (mul_pos hM hT) hM]
    nlinarith [hsq, hM]
  exact ⟨hlo, hhi1, hhi2⟩

/-! ## 第三部分：初等 2h 阶 Hölder–Rényi 碰撞熵转移与无进位数字唯一性 -/

private lemma prob_sum_pow_succ {ι : Type*} (s : Finset ι) (p u : ι → ℝ)
    (hp : ∀ i ∈ s, 0 ≤ p i) (hsum : ∑ i ∈ s, p i = 1) (hu : ∀ i ∈ s, 0 ≤ u i) (m : ℕ) :
    (∑ i ∈ s, p i * u i) * (∑ i ∈ s, p i * u i ^ m) ≤ ∑ i ∈ s, p i * u i ^ (m + 1) := by
  have hnonneg : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, p i * p j * ((u i - u j) * (u i ^ m - u j ^ m)) := by
    refine Finset.sum_nonneg fun i hi => Finset.sum_nonneg fun j hj => ?_
    have hpp : 0 ≤ p i * p j := mul_nonneg (hp i hi) (hp j hj)
    rcases le_or_gt (u i) (u j) with hij | hij
    · have hpow : u i ^ m ≤ u j ^ m := pow_le_pow_left₀ (hu i hi) hij m
      exact mul_nonneg hpp (mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith))
    · have hpow : u j ^ m ≤ u i ^ m := pow_le_pow_left₀ (hu j hj) hij.le m
      exact mul_nonneg hpp (mul_nonneg (by linarith) (by linarith))
  have hexp : ∑ i ∈ s, ∑ j ∈ s, p i * p j * ((u i - u j) * (u i ^ m - u j ^ m))
      = 2 * ((∑ i ∈ s, p i) * (∑ i ∈ s, p i * u i ^ (m + 1))
          - (∑ i ∈ s, p i * u i) * (∑ i ∈ s, p i * u i ^ m)) := by
    have hterm : ∀ i j, p i * p j * ((u i - u j) * (u i ^ m - u j ^ m))
        = (p i * u i ^ (m + 1)) * p j - (p i * u i) * (p j * u j ^ m)
          - (p i * u i ^ m) * (p j * u j) + p i * (p j * u j ^ (m + 1)) := by
      intro i j; ring
    simp_rw [hterm, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum, ← Finset.sum_mul]
    ring
  rw [hexp, hsum, one_mul] at hnonneg
  linarith

private lemma prob_sum_pow_le {ι : Type*} (s : Finset ι) (p u : ι → ℝ)
    (hp : ∀ i ∈ s, 0 ≤ p i) (hsum : ∑ i ∈ s, p i = 1) (hu : ∀ i ∈ s, 0 ≤ u i) :
    ∀ m : ℕ, 1 ≤ m → (∑ i ∈ s, p i * u i) ^ m ≤ ∑ i ∈ s, p i * u i ^ m
  | 0, hm => by omega
  | 1, _ => by simp
  | m + 2, _ => by
    have ih := prob_sum_pow_le s p u hp hsum hu (m + 1) (by omega)
    have h0 : 0 ≤ ∑ i ∈ s, p i * u i :=
      Finset.sum_nonneg fun i hi => mul_nonneg (hp i hi) (hu i hi)
    calc (∑ i ∈ s, p i * u i) ^ (m + 2)
        = (∑ i ∈ s, p i * u i) * (∑ i ∈ s, p i * u i) ^ (m + 1) := by ring
      _ ≤ (∑ i ∈ s, p i * u i) * (∑ i ∈ s, p i * u i ^ (m + 1)) :=
          mul_le_mul_of_nonneg_left ih h0
      _ ≤ ∑ i ∈ s, p i * u i ^ (m + 2) :=
          prob_sum_pow_succ s p u hp hsum hu (m + 1)

/-- 离散/黎曼和版本的 `k` 阶 Hölder–Rényi 碰撞熵转移界（取 `k = 2h`）。 -/
theorem holder_renyi_transfer {ι : Type*} (s : Finset ι) (w F Z : ι → ℝ)
    {Ssup L1 Ch : ℝ} {k : ℕ} (hk : 1 ≤ k)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hF : ∀ i ∈ s, 0 ≤ F i) (hZ : ∀ i ∈ s, 0 ≤ Z i)
    (hSup : ∀ i ∈ s, F i ≤ Ssup) (hSsup0 : 0 ≤ Ssup)
    (hL1 : ∑ i ∈ s, w i * F i ≤ L1) (hCh : ∑ i ∈ s, w i * Z i ^ k ≤ Ch) (hCh0 : 0 ≤ Ch) :
    (∑ i ∈ s, w i * F i * Z i) ^ k ≤ Ssup * L1 ^ (k - 1) * Ch := by
  set S1 := ∑ i ∈ s, w i * F i
  have hS1_nn : 0 ≤ S1 := Finset.sum_nonneg fun i hi => mul_nonneg (hw i hi) (hF i hi)
  have hL1_nn : 0 ≤ L1 := le_trans hS1_nn hL1
  rcases hS1_nn.eq_or_lt with h0 | hpos
  · have hall : ∀ i ∈ s, w i * F i = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg fun i hi => mul_nonneg (hw i hi) (hF i hi)).mp h0.symm
    have hsum0 : ∑ i ∈ s, w i * F i * Z i = 0 := by
      refine Finset.sum_eq_zero fun i hi => ?_
      rw [hall i hi, zero_mul]
    rw [hsum0, zero_pow (by omega)]
    positivity
  · set p : ι → ℝ := fun i => w i * F i / S1
    have hp : ∀ i ∈ s, 0 ≤ p i := fun i hi => div_nonneg (mul_nonneg (hw i hi) (hF i hi)) hpos.le
    have hpsum : ∑ i ∈ s, p i = 1 := by
      dsimp [p]; simp only [div_eq_mul_inv, ← Finset.sum_mul]; exact mul_inv_cancel₀ hpos.ne'
    have hj := prob_sum_pow_le s p Z hp hpsum hZ k hk
    have hrew : ∑ i ∈ s, p i * Z i = (∑ i ∈ s, w i * F i * Z i) / S1 := by
      dsimp [p]; simp only [div_eq_mul_inv, Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => by ring
    rw [hrew, div_pow, div_le_iff₀ (pow_pos hpos k)] at hj
    have hbound : (∑ i ∈ s, p i * Z i ^ k) * S1 ^ k ≤ Ssup * S1 ^ (k - 1) * Ch := by
      have hk1 : S1 ^ k = S1 * S1 ^ (k - 1) := by
        cases k with
        | zero => omega
        | succ m => simp [pow_succ']
      have hsum_p : (∑ i ∈ s, p i * Z i ^ k) * S1 = ∑ i ∈ s, w i * F i * Z i ^ k := by
        dsimp [p]; rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun i _ => ?_
        have hne := hpos.ne'; field_simp [hne]
      have hle_sup : ∑ i ∈ s, w i * F i * Z i ^ k ≤ Ssup * ∑ i ∈ s, w i * Z i ^ k := by
        rw [Finset.mul_sum]
        refine Finset.sum_le_sum fun i hi => ?_
        have h1 : w i * F i ≤ w i * Ssup := mul_le_mul_of_nonneg_left (hSup i hi) (hw i hi)
        have h2 := mul_le_mul_of_nonneg_right h1 (pow_nonneg (hZ i hi) k)
        linarith
      calc (∑ i ∈ s, p i * Z i ^ k) * S1 ^ k
          = ((∑ i ∈ s, p i * Z i ^ k) * S1) * S1 ^ (k - 1) := by rw [hk1]; ring
        _ = (∑ i ∈ s, w i * F i * Z i ^ k) * S1 ^ (k - 1) := by rw [hsum_p]
        _ ≤ (Ssup * ∑ i ∈ s, w i * Z i ^ k) * S1 ^ (k - 1) :=
            mul_le_mul_of_nonneg_right hle_sup (pow_nonneg hpos.le _)
        _ ≤ (Ssup * Ch) * S1 ^ (k - 1) :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hCh hSsup0) (pow_nonneg hpos.le _)
        _ = Ssup * S1 ^ (k - 1) * Ch := by ring
    have hmono : Ssup * S1 ^ (k - 1) * Ch ≤ Ssup * L1 ^ (k - 1) * Ch := by
      have hp_le : S1 ^ (k - 1) ≤ L1 ^ (k - 1) := pow_le_pow_left₀ hpos.le hL1 (k - 1)
      have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp_le hSsup0) hCh0
      linarith
    exact le_trans hj (le_trans hbound hmono)

/-- 低位优先的 `b` 进制数字求值。 -/
def baseEval (b : ℕ) : List ℕ → ℕ
  | [] => 0
  | d :: ds => d + b * baseEval b ds

/-- 无进位 `b` 进制数字表示唯一性。 -/
theorem baseEval_eq_iff {b : ℕ} :
    ∀ {u v : List ℕ}, u.length = v.length →
      (∀ x ∈ u, x < b) → (∀ y ∈ v, y < b) →
      baseEval b u = baseEval b v → u = v
  | [], [], _, _, _, _ => rfl
  | x :: xs, y :: ys, hlen, hu, hv, heq => by
    have hx : x < b := hu x (by simp)
    have hy : y < b := hv y (by simp)
    have hb : 0 < b := lt_of_le_of_lt (Nat.zero_le x) hx
    simp only [baseEval] at heq
    have hmod := congrArg (· % b) heq
    rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at hmod
    subst hmod
    have htail : baseEval b xs = baseEval b ys := by
      have hmul : b * baseEval b xs = b * baseEval b ys := Nat.add_left_cancel heq
      exact Nat.eq_of_mul_eq_mul_left hb hmul
    congr 1
    exact baseEval_eq_iff (Nat.succ.inj hlen)
      (fun z hz => hu z (by simp [hz]))
      (fun z hz => hv z (by simp [hz])) htail

private lemma baseEval_sum_ofFn {h b : ℕ} :
    ∀ {d : ℕ} (Z : Fin h → Fin d → ℕ),
      ∑ i : Fin h, baseEval b (List.ofFn (Z i))
      = baseEval b (List.ofFn fun j => ∑ i : Fin h, Z i j)
  | 0, _ => by simp [baseEval]
  | _ + 1, Z => by
    simp only [List.ofFn_succ, baseEval, Finset.sum_add_distrib, ← Finset.mul_sum]
    congr 2
    exact baseEval_sum_ofFn (fun i j => Z i j.succ)

/-- 若 `h` 个 `d` 维数字向量各位均 `< p` 且 `h * (p - 1) < b`，
    则其 `b` 进制和相等必导致各位数字之和逐位相等（无进位）。 -/
theorem noCarry_digit_sums_eq {h d p b : ℕ} (hp : 0 < p) (hnc : h * (p - 1) < b)
    (X Y : Fin h → Fin d → ℕ)
    (hX : ∀ i j, X i j < p) (hY : ∀ i j, Y i j < p)
    (hsum : ∑ i : Fin h, baseEval b (List.ofFn (X i))
          = ∑ i : Fin h, baseEval b (List.ofFn (Y i))) :
    ∀ j : Fin d, ∑ i : Fin h, X i j = ∑ i : Fin h, Y i j := by
  have hbound : ∀ Z : Fin h → Fin d → ℕ, (∀ i j, Z i j < p) →
      ∀ x ∈ List.ofFn (fun j => ∑ i : Fin h, Z i j), x < b := by
    intro Z hZ x hx
    rw [List.mem_ofFn] at hx
    obtain ⟨j, rfl⟩ := hx
    have hle : ∑ i : Fin h, Z i j ≤ ∑ _i : Fin h, (p - 1) :=
      Finset.sum_le_sum fun i _ => by have := hZ i j; omega
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at hle
    exact lt_of_le_of_lt hle hnc
  rw [baseEval_sum_ofFn X, baseEval_sum_ofFn Y] at hsum
  have hlist := baseEval_eq_iff (by simp) (hbound X hX) (hbound Y hY) hsum
  intro j
  have := congrArg (fun l => l[j]?) hlist
  simpa using this

/-! ## 第四部分：三重等价表出、素数坐标扩维 KL 与异常传播矛盾 -/

/-- 反射奇投影与 Bhattacharyya / 半阶 Rényi 重叠恒等式（PR #8 §4）。 -/
theorem reflection_bhattacharyya_id {ι : Type*} (s : Finset ι) (σ : ι → ι)
    (hσ_mem : ∀ n ∈ s, σ n ∈ s) (hσ_inv : ∀ n ∈ s, σ (σ n) = n)
    (f : ι → ℝ) (hf : ∀ n ∈ s, 0 ≤ f n)
    (hZ : 0 < ∑ n ∈ s, f n ^ 2) :
    let Z := ∑ n ∈ s, f n ^ 2
    let P := fun n => f n ^ 2 / Z
    (∑ n ∈ s, f n * f (σ n)) / Z = 1 - 2 * (∑ n ∈ s, ((f n - f (σ n)) / 2) ^ 2) / Z
    ∧ (∑ n ∈ s, f n * f (σ n)) / Z = ∑ n ∈ s, Real.sqrt (P n * P (σ n)) := by
  intro Z P
  have hsym : ∑ n ∈ s, f (σ n) ^ 2 = Z := by
    dsimp [Z]
    refine Finset.sum_bij (fun n _ => σ n) hσ_mem ?_ ?_ (fun _ _ => rfl)
    · intro a ha b hb hab
      have := congrArg σ hab
      rw [hσ_inv a ha, hσ_inv b hb] at this; exact this
    · intro b hb
      exact ⟨σ b, hσ_mem b hb, hσ_inv b hb⟩
  constructor
  · have hquad : 2 * ∑ n ∈ s, ((f n - f (σ n)) / 2) ^ 2
        = Z - ∑ n ∈ s, f n * f (σ n) := by
      have hterm : ∀ n, 2 * ((f n - f (σ n)) / 2) ^ 2
          = (f n ^ 2 + f (σ n) ^ 2) / 2 - f n * f (σ n) := by intro n; ring
      rw [Finset.mul_sum]
      simp_rw [hterm, Finset.sum_sub_distrib]
      have hadd : ∑ n ∈ s, (f n ^ 2 + f (σ n) ^ 2) / 2 = Z := by
        simp only [div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_add_distrib, hsym]
        change (Z + Z) * 2⁻¹ = Z; ring
      rw [hadd]
    have hsub : Z - 2 * ∑ n ∈ s, ((f n - f (σ n)) / 2) ^ 2 = ∑ n ∈ s, f n * f (σ n) := by
      linarith [hquad]
    calc (∑ n ∈ s, f n * f (σ n)) / Z
        = (Z - 2 * ∑ n ∈ s, ((f n - f (σ n)) / 2) ^ 2) / Z := by rw [hsub]
      _ = 1 - 2 * (∑ n ∈ s, ((f n - f (σ n)) / 2) ^ 2) / Z := by
          rw [sub_div, div_self hZ.ne', mul_div_assoc]
  · simp only [div_eq_mul_inv, Finset.sum_mul]
    refine Finset.sum_congr rfl fun n hn => ?_
    dsimp [P]
    have hprod : f n ^ 2 / Z * (f (σ n) ^ 2 / Z) = (f n * f (σ n) / Z) ^ 2 := by ring
    rw [hprod, Real.sqrt_sq (div_nonneg (mul_nonneg (hf n hn) (hf (σ n) (hσ_mem n hn))) hZ.le)]
    ring

/-- 素数坐标扩维的精确相对熵代价 `D(P_{k,s} ‖ P_{k+1,s}) = −log(1 − q)`（取 `q = p_{k+1}^{-s}`）。 -/
theorem primeCoord_expansion_kl {ι : Type*} (s : Finset ι) (P : ι → ℝ) {q : ℝ}
    (hP : ∀ n ∈ s, 0 ≤ P n) (hPsum : ∑ n ∈ s, P n = 1)
    (_hq0 : 0 ≤ q) (hq1 : q < 1) :
    ∑ n ∈ s, klTerm (P n) ((1 - q) * P n) = -log (1 - q) := by
  have h1q : 0 < 1 - q := by linarith
  have hterm : ∀ n ∈ s, klTerm (P n) ((1 - q) * P n) = P n * (-log (1 - q)) := by
    intro n hn
    unfold klTerm
    rcases (hP n hn).eq_or_lt with h0 | hpos
    · rw [← h0]; simp
    · have hdiv : P n / ((1 - q) * P n) = (1 - q)⁻¹ := by
        field_simp [hpos.ne', h1q.ne']
      rw [hdiv, Real.log_inv]
  rw [Finset.sum_congr rfl hterm, ← Finset.sum_mul, hPsum, one_mul]

/-- 邻域平均至逐点中心的反三角不等式与 Markov 异常传播矛盾（PR #8 §12）。 -/
theorem anomaly_propagation_contradiction {ι : Type*} (s : Finset ι) (w b : ι → ℝ)
    {bN ε δ : ℝ}
    (hw : ∀ p ∈ s, 0 ≤ w p) (hwsum : ∑ p ∈ s, w p = 1)
    (hb : ∀ p ∈ s, 0 ≤ b p) (hbN : 0 ≤ bN)
    (hε : 0 < ε) (_hδ : 0 < δ)
    (hprop : bN ≥ ε → δ ≤ ∑ p ∈ s.filter (fun p => ε / 2 ≤ b p), w p) :
    let VN := ∑ p ∈ s, w p * |bN - b p|
    |VN - bN| ≤ ∑ p ∈ s, w p * b p
    ∧ (∑ p ∈ s, w p * b p < δ * (ε / 2) → bN < ε) := by
  intro VN
  constructor
  · have hrew : VN - bN = ∑ p ∈ s, w p * (|bN - b p| - bN) := by
      dsimp [VN]
      simp_rw [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hwsum, one_mul]
    rw [hrew]
    calc |∑ p ∈ s, w p * (|bN - b p| - bN)|
        ≤ ∑ p ∈ s, |w p * (|bN - b p| - bN)| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ p ∈ s, w p * |(|bN - b p| - bN)| := by
          refine Finset.sum_congr rfl fun p hp => by rw [abs_mul, abs_of_nonneg (hw p hp)]
      _ ≤ ∑ p ∈ s, w p * b p := by
          refine Finset.sum_le_sum fun p hp => mul_le_mul_of_nonneg_left ?_ (hw p hp)
          rw [abs_le]
          constructor
          · have h1 := le_abs_self (bN - b p); linarith
          · have h2 : |bN - b p| ≤ |bN| + |b p| := by
              simpa [sub_eq_add_neg] using abs_add_le bN (-b p)
            rw [abs_of_nonneg hbN, abs_of_nonneg (hb p hp)] at h2
            linarith
  · intro hsmall
    by_contra hge
    push Not at hge
    have hmarkov : δ * (ε / 2) ≤ ∑ p ∈ s, w p * b p := by
      have h1 : (ε / 2) * ∑ p ∈ s.filter (fun p => ε / 2 ≤ b p), w p
          ≤ ∑ p ∈ s.filter (fun p => ε / 2 ≤ b p), w p * b p := by
        rw [Finset.mul_sum]
        refine Finset.sum_le_sum fun p hp => ?_
        simp only [mem_filter] at hp
        have := mul_le_mul_of_nonneg_left hp.2 (hw p hp.1)
        linarith
      have h2 : ∑ p ∈ s.filter (fun p => ε / 2 ≤ b p), w p * b p
          ≤ ∑ p ∈ s, w p * b p :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
          fun p hp _ => mul_nonneg (hw p hp) (hb p hp)
      have h3 := mul_le_mul_of_nonneg_left (hprop hge) (by linarith : 0 ≤ ε / 2)
      linarith
    linarith

end GoldbachEntropy
