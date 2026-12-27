import GoldbachEntropy.MultiOrbit

/-! # 附录 I.6：格林猜想解码熵夹逼、跨空间缺额转移与奇偶切换停机族

对应 PR #10（`discussions/2026-12-27-grimm-proof-complexity/note.typ`）的核心可形式化结论：
1. `grimm_three_consecutive`：标准自然数上任意三个连续整数（首项非素数）均有三个两两不同的素因子
   （即三项格林句 `D_3` 成立，与 Shepherdson `IOpen` 模型中的失败形成对照）。
2. `grimm_fiber_entropy_sandwich`：有限赋值下平均条件解码熵（以 2 为底）满足无微积分双侧夹逼
   `2d / |X| ≤ H_2(U | f(U)) ≤ (d + 1) log_2(d + 1) / |X|`，其中 `d = |X| - |f(X)|`。
3. `grimm_zero_deficiency_of_entropy_lt`：离散跳变阈值——当 `H_2(U | f(U)) < 2 / |X|` 时亏损必归零。
4. `deficiency_transfer_bound`：跨空间标签变换的匹配损耗界 `|M_A| ≤ |M_B| + s + t`。
5. `no_linear_bound_add_by_mul`：加性度量 `d_+(1, p) = p - 1` 与乘性素数坐标 `ℓ¹` 度量 `d_×(1, p) = 1`
   无线性上界。
6. `halting_sumset_all_even_of_none` 与 `halting_sumset_exact_missing`：
   奇偶切换序列 `A_e + A_e` 的精确覆盖/遗漏集合 `{4h - 2, 4h}` 刻画。

全文件零 `sorry`、零自定义公理。 -/

open Real Finset

namespace GoldbachEntropy

private lemma nat_four_pow_le_self_pow (m : ℕ) (hm : 1 ≤ m) : 4 ^ (m - 1) ≤ m ^ m := by
  by_cases h4 : m < 4
  · have hm3 : m = 1 ∨ m = 2 ∨ m = 3 := by omega
    rcases hm3 with rfl | rfl | rfl <;> decide
  · have h4' : 4 ≤ m := by omega
    calc 4 ^ (m - 1) ≤ 4 ^ m := Nat.pow_le_pow_right (by norm_num) (Nat.sub_le m 1)
      _ ≤ m ^ m := Nat.pow_le_pow_left h4' m

private lemma two_sub_one_le_mul_log2 (m : ℕ) (hm : 1 ≤ m) :
    2 * ((m : ℝ) - 1) ≤ (m : ℝ) * (log (m : ℝ) / log 2) := by
  have hlog2 : 0 < log 2 := log_pos (by norm_num)
  have hpow : ((4 ^ (m - 1) : ℕ) : ℝ) ≤ ((m ^ m : ℕ) : ℝ) := by
    exact_mod_cast nat_four_pow_le_self_pow m hm
  have hpos : (0 : ℝ) < ((4 ^ (m - 1) : ℕ) : ℝ) := by positivity
  have hlog := log_le_log hpos hpow
  simp only [Nat.cast_pow, Nat.cast_ofNat, log_pow] at hlog
  have hlog4 : log (4 : ℝ) = 2 * log 2 := by
    have h42 : (4 : ℝ) = (2 : ℝ) ^ (2 : ℕ) := by norm_num
    rw [h42, log_pow]; ring
  rw [hlog4] at hlog
  have hm1 : ((m - 1 : ℕ) : ℝ) = (m : ℝ) - 1 := Nat.cast_sub hm
  rw [hm1] at hlog
  rw [mul_div_assoc', le_div_iff₀ hlog2]
  linarith

private lemma subadd_one_add_mul_log (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (1 + a) * log (1 + a) + (1 + b) * log (1 + b) ≤ (1 + a + b) * log (1 + a + b) := by
  have h1a : 0 < 1 + a := by linarith
  have h1b : 0 < 1 + b := by linarith
  have h1ab : 0 < 1 + a + b := by linarith
  rcases eq_or_lt_of_le ha with rfl | _
  · simp
  rcases eq_or_lt_of_le hb with rfl | _
  · simp
  have hbound : log ((1 + a) * (1 + b) / (1 + a + b)) ≤
      (1 + a) * (1 + b) / (1 + a + b) - 1 :=
    log_le_sub_one_of_pos (by positivity)
  have hlog_split : log ((1 + a) * (1 + b) / (1 + a + b)) =
      log (1 + a) + log (1 + b) - log (1 + a + b) := by
    rw [log_div (by positivity) (ne_of_gt h1ab), log_mul (ne_of_gt h1a) (ne_of_gt h1b)]
  have h1 : log (1 + a) ≤ (1 + a) / (1 + a + b) - 1 + log (1 + a + b) := by
    have h := log_le_sub_one_of_pos (div_pos h1a h1ab)
    rw [log_div (ne_of_gt h1a) (ne_of_gt h1ab)] at h; linarith
  have h2 : log (1 + b) ≤ (1 + b) / (1 + a + b) - 1 + log (1 + a + b) := by
    have h := log_le_sub_one_of_pos (div_pos h1b h1ab)
    rw [log_div (ne_of_gt h1b) (ne_of_gt h1ab)] at h; linarith
  have hsum : a * log (1 + a) + b * log (1 + b) + (log (1 + a) + log (1 + b)) ≤
      (1 + a + b) * log (1 + a + b) - a * b / (1 + a + b) := by
    have ha1 := mul_le_mul_of_nonneg_left h1 ha
    have hb2 := mul_le_mul_of_nonneg_left h2 hb
    rw [hlog_split] at hbound
    have hident : a * ((1 + a) / (1 + a + b) - 1 + log (1 + a + b)) +
        b * ((1 + b) / (1 + a + b) - 1 + log (1 + a + b)) +
        ((1 + a) * (1 + b) / (1 + a + b) - 1 + log (1 + a + b)) =
        (1 + a + b) * log (1 + a + b) - a * b / (1 + a + b) := by
      field_simp [ne_of_gt h1ab]; ring
    linarith
  have hab_nonneg : 0 ≤ a * b / (1 + a + b) := by positivity
  linarith

private lemma sum_one_add_mul_log_le {β : Type*} [DecidableEq β]
    (S : Finset β) (u : β → ℝ) (hu : ∀ y ∈ S, 0 ≤ u y) :
    ∑ y ∈ S, (1 + u y) * log (1 + u y) ≤
      (1 + ∑ y ∈ S, u y) * log (1 + ∑ y ∈ S, u y) := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert b s hb ih =>
    have hus : ∀ y ∈ s, 0 ≤ u y := fun y hy => hu y (mem_insert_of_mem hy)
    have hub : 0 ≤ u b := hu b (mem_insert_self b s)
    have hsum_s : 0 ≤ ∑ y ∈ s, u y := sum_nonneg hus
    rw [sum_insert hb, sum_insert hb]
    calc (1 + u b) * log (1 + u b) + ∑ y ∈ s, (1 + u y) * log (1 + u y)
        ≤ (1 + u b) * log (1 + u b) + (1 + ∑ y ∈ s, u y) * log (1 + ∑ y ∈ s, u y) := by
          linarith [ih hus]
      _ ≤ (1 + u b + ∑ y ∈ s, u y) * log (1 + u b + ∑ y ∈ s, u y) :=
          subadd_one_add_mul_log (u b) (∑ y ∈ s, u y) hub hsum_s
      _ = (1 + (u b + ∑ y ∈ s, u y)) * log (1 + (u b + ∑ y ∈ s, u y)) := by
          ring_nf

/-- 标准自然数上的三项格林句 `D_3`（与 Shepherdson `IOpen` 模型中 `H+2, H+3, H+4` 失败形成对照）。 -/
theorem grimm_three_consecutive (n : ℕ) (hn : 1 ≤ n) (hc1 : ¬ (n + 1).Prime) :
    ∃ p₁ p₂ p₃ : ℕ, p₁.Prime ∧ p₂.Prime ∧ p₃.Prime ∧
      p₁ ≠ p₂ ∧ p₁ ≠ p₃ ∧ p₂ ≠ p₃ ∧
      p₁ ∣ (n + 1) ∧ p₂ ∣ (n + 2) ∧ p₃ ∣ (n + 3) := by
  rcases Nat.exists_prime_and_dvd (by omega : n + 2 ≠ 1) with ⟨p₂, hp₂, hdvd₂⟩
  have hnot12 : ∀ p : ℕ, p.Prime → p ∣ (n + 1) → p ∣ (n + 2) → False := by
    intro p hp h1 h2
    have hd1 : p ∣ 1 := by
      have : p ∣ (n + 2) - (n + 1) := Nat.dvd_sub h2 h1
      simpa using this
    exact hp.not_dvd_one hd1
  have hnot23 : ∀ p : ℕ, p.Prime → p ∣ (n + 2) → p ∣ (n + 3) → False := by
    intro p hp h2 h3
    have hd1 : p ∣ 1 := by
      have : p ∣ (n + 3) - (n + 2) := Nat.dvd_sub h3 h2
      simpa using this
    exact hp.not_dvd_one hd1
  by_cases heven : 2 ∣ (n + 1)
  · rcases heven with ⟨m, hm⟩
    have hm_ge2 : 2 ≤ m := by
      by_contra hlt
      have hm1 : m = 1 := by omega
      rw [hm1] at hm
      have : n + 1 = 2 := by omega
      rw [this] at hc1
      exact hc1 Nat.prime_two
    have hn3 : n + 3 = 2 * (m + 1) := by omega
    by_cases hmeven : 2 ∣ m
    · rcases Nat.exists_prime_and_dvd (by omega : m + 1 ≠ 1) with ⟨q, hq, hqdvd⟩
      have hq_ne2 : q ≠ 2 := by
        intro hq2; rw [hq2] at hqdvd
        rcases hmeven with ⟨k, rfl⟩
        omega
      have hqdvd3 : q ∣ n + 3 := by
        rw [hn3]; exact dvd_mul_of_dvd_right hqdvd 2
      refine ⟨2, p₂, q, Nat.prime_two, hp₂, hq, ?_, hq_ne2.symm, ?_, ⟨m, hm⟩, hdvd₂, hqdvd3⟩
      · intro heq; exact hnot12 2 Nat.prime_two ⟨m, hm⟩ (heq ▸ hdvd₂)
      · intro heq; exact hnot23 p₂ hp₂ hdvd₂ (heq ▸ hqdvd3)
    · rcases Nat.exists_prime_and_dvd (by omega : m ≠ 1) with ⟨q, hq, hqdvd⟩
      have hq_ne2 : q ≠ 2 := by
        intro hq2; rw [hq2] at hqdvd; exact hmeven hqdvd
      have hqdvd1 : q ∣ n + 1 := by
        rw [hm]; exact dvd_mul_of_dvd_right hqdvd 2
      refine ⟨q, p₂, 2, hq, hp₂, Nat.prime_two, ?_, hq_ne2, ?_, hqdvd1, hdvd₂, ⟨m + 1, hn3⟩⟩
      · intro heq; exact hnot12 q hq hqdvd1 (heq ▸ hdvd₂)
      · intro heq; exact hnot23 p₂ hp₂ hdvd₂ (heq ▸ ⟨m + 1, hn3⟩)
  · rcases Nat.exists_prime_and_dvd (by omega : n + 1 ≠ 1) with ⟨p₁, hp₁, hdvd₁⟩
    rcases Nat.exists_prime_and_dvd (by omega : n + 3 ≠ 1) with ⟨p₃, hp₃, hdvd₃⟩
    refine ⟨p₁, p₂, p₃, hp₁, hp₂, hp₃, ?_, ?_, ?_, hdvd₁, hdvd₂, hdvd₃⟩
    · intro heq; exact hnot12 p₁ hp₁ hdvd₁ (heq ▸ hdvd₂)
    · intro heq
      have hd2 : p₁ ∣ 2 := by
        have : p₁ ∣ (n + 3) - (n + 1) := Nat.dvd_sub (heq ▸ hdvd₃) hdvd₁
        simpa using this
      have hp1_2 : p₁ = 2 := (Nat.dvd_prime Nat.prime_two).mp hd2 |>.resolve_left hp₁.ne_one
      rw [hp1_2] at hdvd₁; exact heven hdvd₁
    · intro heq; exact hnot23 p₂ hp₂ hdvd₂ (heq ▸ hdvd₃)

/-- 有限赋值 `f : α → β` 在样本集 `X` 上的纤维大小 `m_y = |{x ∈ X : f(x) = y}|`。 -/
def fiberCard {α β : Type*} [DecidableEq β] (X : Finset α) (f : α → β) (y : β) : ℕ :=
  (X.filter (fun x => f x = y)).card

/-- 以 2 为底的平均条件解码熵 `H_2(U | f(U)) = (1/|X|) ∑_{y ∈ f(X)} m_y log_2 m_y`。 -/
noncomputable def condDecodeEntropy {α β : Type*} [DecidableEq α] [DecidableEq β]
    (X : Finset α) (f : α → β) : ℝ :=
  (1 / (X.card : ℝ)) * ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * (log (fiberCard X f y) / log 2)

private lemma sum_fiberCard_eq_card {α β : Type*} [DecidableEq α] [DecidableEq β]
    (X : Finset α) (f : α → β) :
    ∑ y ∈ X.image f, fiberCard X f y = X.card := by
  simpa [fiberCard] using (Finset.card_eq_sum_card_image f X).symm

private lemma one_le_fiberCard_of_mem_image {α β : Type*} [DecidableEq α] [DecidableEq β]
    {X : Finset α} {f : α → β} {y : β} (hy : y ∈ X.image f) :
    1 ≤ fiberCard X f y := by
  rcases mem_image.mp hy with ⟨x, hx, rfl⟩
  exact Finset.card_pos.mpr ⟨x, mem_filter.mpr ⟨hx, rfl⟩⟩

/-- 格林猜想条件解码熵双侧夹逼定理（PR #10 命题 2）：
    对任意有限集 `X` 与赋值 `f : α → β`，记像集亏空 `d = |X| - |f(X)|`，则
    `2d / |X| ≤ H_2(U | f(U)) ≤ (d + 1) log_2(d + 1) / |X|`。 -/
theorem grimm_fiber_entropy_sandwich {α β : Type*} [DecidableEq α] [DecidableEq β]
    (X : Finset α) (f : α → β) :
    let d := X.card - (X.image f).card
    2 * (d : ℝ) / (X.card : ℝ) ≤ condDecodeEntropy X f ∧
      condDecodeEntropy X f ≤ ((d + 1 : ℝ) * (log (d + 1 : ℝ) / log 2)) / (X.card : ℝ) := by
  intro d
  by_cases hX : X.card = 0
  · simp [condDecodeEntropy, hX, d]
  have hXpos : (0 : ℝ) < (X.card : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hX)
  have hlog2 : 0 < log 2 := log_pos (by norm_num)
  have hle_card : (X.image f).card ≤ X.card := Finset.card_image_le
  have hd_cast : (d : ℝ) = (X.card : ℝ) - ((X.image f).card : ℝ) := Nat.cast_sub hle_card
  have hsum_nat : ∑ y ∈ X.image f, fiberCard X f y = X.card := sum_fiberCard_eq_card X f
  have hsum_real : ∑ y ∈ X.image f, (fiberCard X f y : ℝ) = (X.card : ℝ) := by
    exact_mod_cast hsum_nat
  constructor
  · have hlow_sum : 2 * (d : ℝ) ≤
        ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * (log (fiberCard X f y) / log 2) := by
      have hterm : ∀ y ∈ X.image f,
          2 * ((fiberCard X f y : ℝ) - 1) ≤
            (fiberCard X f y : ℝ) * (log (fiberCard X f y) / log 2) :=
        fun y hy => two_sub_one_le_mul_log2 _ (one_le_fiberCard_of_mem_image hy)
      have h1 := Finset.sum_le_sum hterm
      have h2 : ∑ y ∈ X.image f, 2 * ((fiberCard X f y : ℝ) - 1) = 2 * (d : ℝ) := by
        rw [← Finset.mul_sum, Finset.sum_sub_distrib, hsum_real, Finset.sum_const,
          nsmul_eq_mul, mul_one, hd_cast]
      linarith
    rw [condDecodeEntropy, one_div_mul_eq_div]
    exact div_le_div_of_nonneg_right hlow_sum (le_of_lt hXpos)
  · let u : β → ℝ := fun y => (fiberCard X f y : ℝ) - 1
    have hu_nonneg : ∀ y ∈ X.image f, 0 ≤ u y := by
      intro y hy
      have hm : (1 : ℝ) ≤ (fiberCard X f y : ℝ) := by
        exact_mod_cast one_le_fiberCard_of_mem_image hy
      dsimp [u]; linarith
    have hu_sum : ∑ y ∈ X.image f, u y = (d : ℝ) := by
      dsimp [u]
      rw [Finset.sum_sub_distrib, hsum_real, Finset.sum_const, nsmul_eq_mul, mul_one, hd_cast]
    have hup_ln : ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * log (fiberCard X f y) ≤
        (d + 1 : ℝ) * log (d + 1 : ℝ) := by
      have hconv := sum_one_add_mul_log_le (X.image f) u hu_nonneg
      have heq : ∑ y ∈ X.image f, (1 + u y) * log (1 + u y) =
          ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * log (fiberCard X f y) := by
        refine Finset.sum_congr rfl fun y _ => ?_
        have : 1 + u y = (fiberCard X f y : ℝ) := by dsimp [u]; ring
        rw [this]
      rw [heq, hu_sum] at hconv
      simpa [add_comm] using hconv
    have hup_log2 : ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * (log (fiberCard X f y) / log 2) ≤
        (d + 1 : ℝ) * (log (d + 1 : ℝ) / log 2) := by
      have hdiv := div_le_div_of_nonneg_right hup_ln (le_of_lt hlog2)
      have hlhs : (∑ y ∈ X.image f, (fiberCard X f y : ℝ) * log (fiberCard X f y)) / log 2 =
          ∑ y ∈ X.image f, (fiberCard X f y : ℝ) * (log (fiberCard X f y) / log 2) := by
        simp only [div_eq_mul_inv, Finset.sum_mul, mul_assoc]
      rw [hlhs, mul_div_assoc] at hdiv
      exact hdiv
    rw [condDecodeEntropy, one_div_mul_eq_div]
    exact div_le_div_of_nonneg_right hup_log2 (le_of_lt hXpos)

/-- 离散跳变阈值定理（PR #10 命题 2 推论）：
    对非空有限集 `X`，一旦条件解码熵严格跌破 `2 / |X|`，则亏空必精确归零（`|f(X)| = |X|` 且 `f` 在 `X` 上单射）。 -/
theorem grimm_zero_deficiency_of_entropy_lt {α β : Type*} [DecidableEq α] [DecidableEq β]
    (X : Finset α) (f : α → β) (hX : X.Nonempty)
    (hlt : condDecodeEntropy X f < 2 / (X.card : ℝ)) :
    (X.image f).card = X.card ∧ Set.InjOn f (X : Set α) := by
  have hXpos : (0 : ℝ) < (X.card : ℝ) := Nat.cast_pos.mpr hX.card_pos
  have hlow := (grimm_fiber_entropy_sandwich X f).1
  have hd_lt : 2 * ((X.card - (X.image f).card : ℕ) : ℝ) / (X.card : ℝ) < 2 / (X.card : ℝ) :=
    lt_of_le_of_lt hlow hlt
  rw [div_lt_div_iff_of_pos_right hXpos] at hd_lt
  have hd_nat : X.card - (X.image f).card < 1 := by
    have : ((X.card - (X.image f).card : ℕ) : ℝ) < (1 : ℝ) := by linarith
    exact_mod_cast this
  have hle : (X.image f).card ≤ X.card := Finset.card_image_le
  have hcard : (X.image f).card = X.card := by omega
  exact ⟨hcard, Finset.injOn_of_card_image_eq hcard⟩

/-- 跨空间标签映射缺额转移界（PR #10 命题 4）：
    若关系 `R_A` 拥有大小 `|M_A|` 的单射匹配，除至多 `s` 个输入例外 `E` 外满足 `R_A x y → R_B x (h y)`，
    且标签映射 `h` 在 `Y_A` 上的碰撞损耗为 `t = |Y_A| - |h(Y_A)|`，则 `R_B` 存在单射匹配 `M_B`
    满足 `|M_A| ≤ |M_B| + s + t`（等价于缺额界 `d(R_B) ≤ d(R_A) + s + t`）。 -/
theorem deficiency_transfer_bound {α β₁ β₂ : Type*}
    [DecidableEq α] [DecidableEq β₁] [DecidableEq β₂]
    (X M_A E : Finset α) (Y_A : Finset β₁)
    (R_A : α → β₁ → Prop) (R_B : α → β₂ → Prop)
    (f_A : α → β₁) (h : β₁ → β₂) (s : ℕ)
    (hMA_sub : M_A ⊆ X) (hInj : Set.InjOn f_A (M_A : Set α))
    (hMA_rel : ∀ x ∈ M_A, f_A x ∈ Y_A ∧ R_A x (f_A x))
    (hE_card : E.card ≤ s)
    (hRel : ∀ x ∈ X, x ∉ E → ∀ y ∈ Y_A, R_A x y → R_B x (h y)) :
    ∃ M_B ⊆ X, Set.InjOn (h ∘ f_A) (M_B : Set α) ∧
      (∀ x ∈ M_B, R_B x (h (f_A x))) ∧
      M_A.card ≤ M_B.card + s + (Y_A.card - (Y_A.image h).card) := by
  let M₁ := M_A \ E
  let A₁ := M₁.image f_A
  have hM₁_sub_MA : M₁ ⊆ M_A := sdiff_subset
  have hM₁_sub_X : M₁ ⊆ X := Subset.trans hM₁_sub_MA hMA_sub
  have hA₁_sub : A₁ ⊆ Y_A := by
    intro y hy
    rcases mem_image.mp hy with ⟨x, hx, rfl⟩
    exact (hMA_rel x (hM₁_sub_MA hx)).1
  have hA₁_card : A₁.card = M₁.card :=
    Finset.card_image_of_injOn (hInj.mono (Finset.coe_subset.mpr hM₁_sub_MA))
  have hsec : ∀ z ∈ M₁.image (h ∘ f_A), ∃ x ∈ M₁, (h ∘ f_A) x = z :=
    fun z hz => mem_image.mp hz
  choose g hg_mem hg_eq using hsec
  let M_B := (M₁.image (h ∘ f_A)).attach.image (fun z => g z.1 z.2)
  have hMB_sub_M₁ : M_B ⊆ M₁ := by
    intro x hx
    rcases mem_image.mp hx with ⟨z, _, rfl⟩
    exact hg_mem z.1 z.2
  have hMB_inj : Set.InjOn (h ∘ f_A) (M_B : Set α) := by
    intro x₁ hx₁ x₂ hx₂ heq
    rcases mem_image.mp (Finset.mem_coe.mp hx₁) with ⟨z₁, _, rfl⟩
    rcases mem_image.mp (Finset.mem_coe.mp hx₂) with ⟨z₂, _, rfl⟩
    have hz : z₁.1 = z₂.1 := by
      rw [← hg_eq z₁.1 z₁.2, ← hg_eq z₂.1 z₂.2]; exact heq
    have hsub : z₁ = z₂ := Subtype.ext hz
    rw [hsub]
  have hMB_card : M_B.card = (A₁.image h).card := by
    have hAttach_inj : Set.InjOn (fun z : {z // z ∈ M₁.image (h ∘ f_A)} => g z.1 z.2)
        (M₁.image (h ∘ f_A)).attach := by
      intro z₁ _ z₂ _ hgeq
      dsimp at hgeq
      apply Subtype.ext
      rw [← hg_eq z₁.1 z₁.2, ← hg_eq z₂.1 z₂.2, hgeq]
    rw [Finset.card_image_of_injOn hAttach_inj, Finset.card_attach]
    have himg : M₁.image (h ∘ f_A) = A₁.image h := by
      simp [A₁, Finset.image_image]
    rw [himg]
  have hcov : Y_A.image h ⊆ A₁.image h ∪ (Y_A \ A₁).image h := by
    intro z hz
    rcases mem_image.mp hz with ⟨y, hy, rfl⟩
    by_cases hyA : y ∈ A₁
    · exact mem_union_left _ (mem_image_of_mem h hyA)
    · exact mem_union_right _ (mem_image_of_mem h (mem_sdiff.mpr ⟨hy, hyA⟩))
  have hsubmod : (Y_A.image h).card ≤ (A₁.image h).card + (Y_A.card - A₁.card) := by
    calc (Y_A.image h).card
        ≤ (A₁.image h ∪ (Y_A \ A₁).image h).card := Finset.card_le_card hcov
      _ ≤ (A₁.image h).card + ((Y_A \ A₁).image h).card := Finset.card_union_le _ _
      _ ≤ (A₁.image h).card + (Y_A \ A₁).card := Nat.add_le_add_left Finset.card_image_le _
      _ = (A₁.image h).card + (Y_A.card - A₁.card) := by
          rw [Finset.card_sdiff, Finset.inter_eq_left.mpr hA₁_sub]
  have hMA_le : M_A.card ≤ M₁.card + s := by
    have h1 : M_A.card ≤ (M_A \ E).card + E.card := by
      have hsub : M_A ⊆ (M_A \ E) ∪ E := by
        intro x hx
        by_cases hxE : x ∈ E
        · exact mem_union_right _ hxE
        · exact mem_union_left _ (mem_sdiff.mpr ⟨hx, hxE⟩)
      exact le_trans (Finset.card_le_card hsub) (Finset.card_union_le _ _)
    exact le_trans h1 (Nat.add_le_add_left hE_card _)
  have hYA_ge : (Y_A.image h).card ≤ Y_A.card := Finset.card_image_le
  have hA₁_le_YA : A₁.card ≤ Y_A.card := Finset.card_le_card hA₁_sub
  refine ⟨M_B, Subset.trans hMB_sub_M₁ hM₁_sub_X, hMB_inj, ?_, ?_⟩
  · intro x hx
    have hxM₁ : x ∈ M₁ := hMB_sub_M₁ hx
    have hxMA : x ∈ M_A := (mem_sdiff.mp hxM₁).1
    have hxnotE : x ∉ E := (mem_sdiff.mp hxM₁).2
    exact hRel x (hMA_sub hxMA) hxnotE (f_A x) (hMA_rel x hxMA).1 (hMA_rel x hxMA).2
  · omega

/-- 加性度量与乘性素数坐标 `ℓ¹` 度量无线性互控（PR #10 第 4 节）：
    对 `(1, p)` 有 `d_×(1, p) = 1` 而 `d_+(1, p) = p - 1`，不存在线性上界 `p - 1 ≤ a · 1 + b`。 -/
theorem no_linear_bound_add_by_mul (a b : ℕ) :
    ∃ p : ℕ, p.Prime ∧ a * 1 + b < p - 1 := by
  rcases Nat.exists_infinite_primes (a + b + 3) with ⟨p, hp_ge, hp_prime⟩
  exact ⟨p, hp_prime, by omega⟩

/-- PR #10 命题 6 的奇偶切换序列元素：`h = none` 时全取偶数 `2n`，
    `h = some h₀` 时在窗口 `h₀ ≤ n < 2h₀` 内切换为奇数 `2n + 1`。 -/
def aElem : Option ℕ → ℕ → ℕ
  | none, n => 2 * n
  | some h, n => if h ≤ n ∧ n < 2 * h then 2 * n + 1 else 2 * n

theorem halting_sumset_all_even_of_none (m : ℕ) (hm : 2 ≤ m) :
    ∃ i j : ℕ, 1 ≤ i ∧ 1 ≤ j ∧ aElem none i + aElem none j = 2 * m := by
  refine ⟨1, m - 1, le_rfl, by omega, ?_⟩
  simp [aElem]; omega

theorem halting_sumset_exact_missing (h : ℕ) (hh : 2 ≤ h) (m : ℕ) (hm : 2 ≤ m) :
    (∃ i j : ℕ, 1 ≤ i ∧ 1 ≤ j ∧ aElem (some h) i + aElem (some h) j = 2 * m) ↔
      (2 * m ≠ 4 * h - 2 ∧ 2 * m ≠ 4 * h) := by
  constructor
  · rintro ⟨i, j, hi, hj, heq⟩
    simp only [aElem] at heq
    split_ifs at heq <;> omega
  · intro ⟨hne1, hne2⟩
    by_cases hm_low : m ≤ h
    · refine ⟨1, m - 1, le_rfl, by omega, ?_⟩
      have h1 : ¬ (h ≤ 1 ∧ 1 < 2 * h) := by omega
      have h2 : ¬ (h ≤ m - 1 ∧ m - 1 < 2 * h) := by omega
      simp [aElem, h1, h2]; omega
    · by_cases hm_mid : m ≤ 2 * h - 2
      · refine ⟨h - 1, m - (h - 1), by omega, by omega, ?_⟩
        have h1 : ¬ (h ≤ h - 1 ∧ h - 1 < 2 * h) := by omega
        have h2 : ¬ (h ≤ m - (h - 1) ∧ m - (h - 1) < 2 * h) := by omega
        simp [aElem, h1, h2]; omega
      · refine ⟨1, m - 1, le_rfl, by omega, ?_⟩
        have h1 : ¬ (h ≤ 1 ∧ 1 < 2 * h) := by omega
        have h2 : ¬ (h ≤ m - 1 ∧ m - 1 < 2 * h) := by omega
        simp [aElem, h1, h2]; omega

end GoldbachEntropy
