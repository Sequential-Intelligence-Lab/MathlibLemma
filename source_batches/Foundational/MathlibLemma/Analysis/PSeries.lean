import Mathlib

lemma SuccDiffBounded.const_mul {C : ℕ} {u : ℕ → ℕ} (h : SuccDiffBounded C u) (c : ℕ) :
    SuccDiffBounded C fun n => c * u n := by
  sorry

lemma SuccDiffBounded.add_const {C : ℕ} {u : ℕ → ℕ} (h : SuccDiffBounded C u) (c : ℕ) :
    SuccDiffBounded C fun n => u n + c := by
  sorry

lemma SuccDiffBounded.comp_succ {C : ℕ} {u : ℕ → ℕ} (h : SuccDiffBounded C u) :
    SuccDiffBounded C fun n => u (n + 1) := by
  sorry

lemma SuccDiffBounded_of_le {C D : ℕ} {u : ℕ → ℕ}
    (hC : SuccDiffBounded C u) (hCD : C ≤ D) :
    SuccDiffBounded D u := by
  sorry

lemma SuccDiffBounded_mono_of_strictMono {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : StrictMono u) :
    Monotone u := by
  sorry

lemma SuccDiffBounded.exists_pos {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hC : 0 < C) :
    ∀ n, u (n + 1) ≤ u (n + 2) := by
  sorry

lemma SuccDiffBounded_succ_le {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) :
    ∀ n, u (n + 1) - u n ≤ C * (u (n + 1) - u n) := by
  sorry

lemma SuccDiffBounded.succDiff_nonneg {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : Monotone u) :
    ∀ n, u (n + 1) - u n ≠ 0 → 0 < u (n + 1) - u n := by
  sorry

lemma StrictMono.succDiff_pos {u : ℕ → ℕ} (hu : StrictMono u) :
    ∀ n, 0 < u (n + 1) - u n := by
  sorry

lemma StrictMono.succDiff_ne_zero {u : ℕ → ℕ} (hu : StrictMono u) :
    ∀ n, u (n + 1) - u n ≠ 0 := by
  sorry

lemma SuccDiffBounded_of_ge_one {C : ℕ} {u : ℕ → ℕ}
    (h : ∀ n, 1 ≤ u (n + 2) - u (n + 1))
    (hC : ∀ n, u (n + 2) - u (n + 1) ≤ C * (u (n + 1) - u n)) :
    SuccDiffBounded C u := by
  sorry

lemma Finset.sum_Ico_antitone_le_head {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (m n : ℕ) :
    (∑ k ∈ Finset.Ico m n, f k) ≤ (n - m) • f m := by
  sorry

lemma Finset.sum_Ico_monotone_ge_tail {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f m ≤ f n) (m n : ℕ) :
    (∑ k ∈ Finset.Ico m n, f k) ≤ (n - m) • f (n - 1) := by
  sorry

lemma Finset.sum_range_antitone_le_head {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (n : ℕ) :
    (∑ k ∈ Finset.range n, f k) ≤ n • f 0 := by
  sorry

lemma Finset.sum_range_succ_antitone_le {M : Type*} [CanonicallyOrderedAddMonoid M]
    {f : ℕ → M} (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) (n : ℕ) :
    (∑ k ∈ Finset.range (n + 1), f k) ≤ (n + 1) • f 0 := by
  sorry

lemma Finset.sum_Ioc_inv_sq_ge {α : Type*} [LinearOrderedField α] {k n : ℕ}
    (hk : k ≠ 0) (hkn : k ≤ n) :
    (∑ i ∈ Finset.Ioc k n, ((i : α) ^ 2)⁻¹) ≥ (n : α)⁻¹ - (k : α)⁻¹ := by
  sorry

lemma Finset.sum_Ioc_inv_pow_le {α : Type*} [LinearOrderedField α]
    (p : ℕ) (hp : 2 ≤ p) {k n : ℕ} (hk : k ≠ 0) (hkn : k ≤ n) :
    (∑ i ∈ Finset.Ioc k n, ((i : α) ^ p)⁻¹)
      ≤ (k : α)^(1 - p) - (n : α)^(1 - p) := by
  sorry

lemma Finset.sum_Ioo_inv_pow_le {α : Type*} [LinearOrderedField α]
    (p : ℕ) (hp : 2 ≤ p) (k n : ℕ) :
    (∑ i ∈ Finset.Ioo k n, ((i : α) ^ p)⁻¹) ≤ (2 : α) * (k + 1 : α)^(1 - p) := by
  sorry

lemma Finset.sum_Ioo_inv_sq_tendsto_atTop {α : Type*} [LinearOrderedField α]
    (k : ℕ) :
    Tendsto (fun n => ∑ i ∈ Finset.Ioo k n, ((i : α) ^ 2)⁻¹) atTop
      (𝓝 (∑' i, ((i + k) : α) ^ (-2))) := by
  sorry

lemma ENNReal.SuccDiffBounded_tsum_le_of_monotone
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (hu : Monotone u)
    (hC : SuccDiffBounded C u) :
    ∑' k, f k ≤ ∑ k ∈ Finset.range (u 0), f k +
      ∑' k, (C * (u (k + 1) - u k)) * f (u k) := by
  sorry

lemma ENNReal.summable_of_le_tsum_schlomilch
    {u : ℕ → ℕ} {f g : ℕ → ℝ≥0∞}
    (h : ∑' k, f k ≤ ∑' k, (u (k + 1) - u k) * g (u k))
    (hg : Summable fun k : ℕ => (u (k + 1) - u k) * g (u k)) :
    Summable f := by
  sorry

lemma ENNReal.tsum_schlomilch_le_tsum
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, 1 < m → m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (h_nonneg : ∀ n, 0 ≤ f n)
    (hu : Monotone u)
    (h_succ_diff : SuccDiffBounded C u) :
    ∑' k, (u (k + 1) - u k) * f (u k) ≤ C * ∑' k, f k + (u 1 - u 0) * f (u 0) := by
  sorry

lemma ENNReal.tsum_schlomilch_ge_zero
    {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (h_nonneg : ∀ n, 0 ≤ f n) :
    0 ≤ ∑' k, (u (k + 1) - u k) * f (u k) := by
  sorry

lemma ENNReal.tsum_condensed_eq_zero_iff
    {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, 1 ≤ m → m ≤ n → f n ≤ f m) :
    (∑' k, (2 : ℕ) ^ k * f (2 ^ k) = 0) ↔ (∀ n, f n = 0) := by
  sorry

lemma NNReal.summable_schlomilch_nonneg_iff
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0}
    (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (hu : StrictMono u)
    (hC_nonzero : C ≠ 0)
    (h_succ_diff : SuccDiffBounded C u) :
    Summable (fun k : ℕ => (u (k + 1) - u k) * f (u k)) ↔ Summable f := by
  sorry

lemma NNReal.summable_condensed_iff_of_nonincreasing
    {f : ℕ → ℝ≥0}
    (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m) :
    Summable (fun k : ℕ => (2 : ℝ≥0) ^ k * f (2 ^ k)) ↔ Summable f := by
  sorry

lemma NNReal.summable_nat_rpow_inv_iff {p : ℝ} :
    Summable (fun n : ℕ => ((n : ℝ≥0) ^ p)⁻¹) ↔ 1 < p := by
  sorry

lemma NNReal.summable_nat_rpow_iff {p : ℝ} :
    Summable (fun n : ℕ => (n : ℝ≥0) ^ p) ↔ p < -1 := by
  sorry

lemma NNReal.summable_one_div_nat_rpow_iff {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ≥0) ^ p) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_rpow_inv_nonneg {p : ℝ} (hp : 0 ≤ p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_rpow_inv_pos {p : ℝ} (hp : 1 < p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry

lemma Real.not_summable_nat_rpow_inv_le_one {p : ℝ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry

lemma Real.summable_one_div_nat_rpow_pos {p : ℝ} (hp : 1 < p) :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.not_summable_one_div_nat_rpow_le_one {p : ℝ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.summable_nat_rpow_iff' {p : ℝ} :
    Summable (fun n : ℕ => (n : ℝ) ^ p) ↔ p < -1 := by
  sorry

lemma Real.summable_one_div_nat_rpow_iff' {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_pow_inv_pos {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry

lemma Real.not_summable_nat_pow_inv_le_one {p : ℕ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℕ => ((n : ℝ) ^ p)⁻¹) := by
  sorry

lemma Real.summable_one_div_nat_pow_pos {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.not_summable_one_div_nat_pow_le_one {p : ℕ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.summable_one_div_int_pow_pos {p : ℕ} (hp : 1 < p) :
    Summable (fun n : ℤ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.not_summable_one_div_int_pow_le_one {p : ℕ} (hp : p ≤ 1) :
    ¬ Summable (fun n : ℤ => 1 / (n : ℝ) ^ p) := by
  sorry

lemma Real.summable_nat_rpow_neg {p : ℝ} (hp : 1 < p) :
    Summable (fun n : ℕ => (n : ℝ) ^ (-p)) := by
  sorry

lemma Real.summable_abs_int_rpow_iff {b : ℝ} :
    Summable (fun n : ℤ => |(n : ℝ)| ^ (-b)) ↔ 1 < b := by
  sorry

lemma Real.summable_abs_int_rpow_ge {b : ℝ} (hb : 1 ≤ b) (hgt : 1 < b) :
    Summable (fun n : ℤ => |(n : ℝ)| ^ (-b)) := by
  sorry

lemma Real.summable_one_div_nat_add_rpow_pos (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable (fun n : ℕ => 1 / |n + a| ^ s) := by
  sorry

lemma Real.not_summable_one_div_nat_add_rpow_le_one (a : ℝ) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable (fun n : ℕ => 1 / |n + a| ^ s) := by
  sorry

lemma Real.summable_one_div_int_add_rpow_pos (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable (fun n : ℤ => 1 / |n + a| ^ s) := by
  sorry

lemma Real.not_summable_one_div_int_add_rpow_le_one (a : ℝ) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable (fun n : ℤ => 1 / |n + a| ^ s) := by
  sorry

lemma Real.summable_pow_div_add_real {x : ℝ} (q k : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => |x / (n + k) ^ q| := by
  sorry

lemma Real.summable_pow_div_add_complex (x : ℂ) (q k : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n + k) ^ q‖ := by
  sorry

lemma Real.summable_pow_div_nat {α : Type*} [NormedField α]
    (x : α) (q : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n : α) ^ q‖ := by
  sorry

lemma Real.summable_pow_div_nat_succ {α : Type*} [NormedField α]
    (x : α) (q : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n + 1 : α) ^ q‖ := by
  sorry

lemma Real.summable_nat_add_rpow_neg (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable fun n : ℕ => |n + a| ^ (-s) := by
  sorry

lemma Real.summable_int_add_rpow_neg (a : ℝ) {s : ℝ} (hs : 1 < s) :
    Summable fun n : ℤ => |n + a| ^ (-s) := by
  sorry

lemma Real.not_summable_nat_add_rpow_nonneg (a : ℝ) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable fun n : ℕ => |n + a| ^ (-s) := by
  sorry

lemma Real.not_summable_int_add_rpow_nonneg (a : ℝ) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable fun n : ℤ => |n + a| ^ (-s) := by
  sorry

lemma Real.not_summable_indicator_one_div_natCast_of_infinite
    (s : Set ℕ) (hs : s.Infinite) :
    ¬ Summable (s.indicator fun n : ℕ => (1 / n : ℝ)) := by
  sorry

lemma Real.not_summable_indicator_one_div_natCast_subset
    {m : ℕ} (hm : m ≠ 0) (k : ZMod m) (s : Set ℕ)
    (hs : {n : ℕ | (n : ZMod m) = k} ⊆ s) :
    ¬ Summable (s.indicator fun n : ℕ => (1 / n : ℝ)) := by
  sorry

lemma Real.not_summable_indicator_one_div_natCast_finite_compl
    (s : Set ℕ) (hs : sᶜ.Finite) :
    ¬ Summable (s.indicator fun n : ℕ => (1 / n : ℝ)) := by
  sorry

lemma Real.summable_geometric_of_abs_lt_one (r : ℝ) (hr : |r| < 1) :
    Summable fun n : ℕ => r ^ n := by
  sorry

lemma Real.summable_nat_rpow_inv_of_lt_two {p : ℝ} (hp : 1 < p) :
    Summable fun n : ℕ => ((n + 1 : ℝ) ^ p)⁻¹ := by
  sorry

lemma Real.summable_one_div_nat_pow_add_one {p : ℕ} (hp : 1 < p) :
    Summable fun n : ℕ => 1 / (n + 1 : ℝ) ^ p := by
  sorry

lemma Real.summable_nat_rpow_inv_from {p : ℝ} (hp : 1 < p) (k : ℕ) :
    Summable fun n : ℕ => ((n + k : ℝ) ^ p)⁻¹ := by
  sorry

lemma Real.summable_one_div_nat_rpow_from {p : ℝ} (hp : 1 < p) (k : ℕ) :
    Summable fun n : ℕ => 1 / (n + k : ℝ) ^ p := by
  sorry

lemma Real.summable_nat_rpow_neg_from {p : ℝ} (hp : 1 < p) (k : ℕ) :
    Summable fun n : ℕ => (n + k : ℝ) ^ (-p) := by
  sorry

lemma Real.summable_one_div_int_pow_shift {p : ℕ} (hp : 1 < p) (k : ℤ) :
    Summable fun n : ℤ => 1 / (n + k : ℝ) ^ p := by
  sorry

lemma Real.summable_abs_int_rpow_shift {b : ℝ} (hb : 1 < b) (k : ℤ) :
    Summable fun n : ℤ => |(n + k : ℤ) : ℝ| ^ (-b) := by
  sorry

lemma Real.not_summable_natCast_inv_from (k : ℕ) :
    ¬ Summable fun n : ℕ => (n + k : ℕ)⁻¹ := by
  sorry

lemma Real.not_summable_one_div_natCast_from (k : ℕ) :
    ¬ Summable fun n : ℕ => 1 / (n + k : ℝ) := by
  sorry

lemma Real.not_summable_one_div_natCast_pow (p : ℕ) (hp : p ≤ 1) :
    ¬ Summable fun n : ℕ => 1 / (n : ℝ) ^ p := by
  sorry

lemma Real.summable_norm_pow_div_add {α : Type*} [RCLike α]
    (x : α) (q k : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x‖ / ‖(↑n + k : α) ^ q‖ := by
  sorry

lemma Real.summable_pow_div_add_iff {α : Type*} [RCLike α]
    (x : α) (q k : ℕ) (hq : 1 < q) :
    Summable (fun n : ℕ => ‖x / (↑n + k) ^ q‖) := by
  sorry

lemma Real.summable_pow_div_add_real_iff (x : ℝ) (q k : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => |x / (n + k : ℝ) ^ q| := by
  sorry

lemma Real.summable_pow_div_add_complex_iff (x : ℂ) (q k : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n + k : ℂ) ^ q‖ := by
  sorry

lemma Real.tendsto_sum_range_one_div_nat_succ_atTop_of_ge
    (a : ℕ) :
    Tendsto (fun n => ∑ i ∈ Finset.Icc a n, (1 / (i : ℝ))) atTop atTop := by
  sorry

lemma Real.tendsto_sum_range_one_div_nat_succ_atTop_iff :
    Tendsto (fun n => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ))) atTop atTop := by
  sorry

lemma Real.summable_one_div_natCast_iff_not_tendsto_atTop :
    ¬ Summable (fun n => 1 / (n : ℝ)) ↔
      Tendsto (fun n => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ))) atTop atTop := by
  sorry

lemma Real.summable_one_div_nat_rpow_iff_decay {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔
      (IsLittleO (fun n : ℕ => 1) (fun n : ℕ => (n : ℝ) ^ p) atTop) := by
  sorry

lemma Real.summable_one_div_nat_rpow_iff_integral_test {p : ℝ} (hp : 1 ≤ p) :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔
      IntegrableOn (fun x : ℝ => 1 / x ^ p) (Set.Icc (1 : ℝ) ⊤) := by
  sorry

lemma Real.summable_one_div_nat_rpow_iff_decay_rate {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔
      (∃ c > 1, p = c) := by
  sorry

lemma Real.summable_one_div_nat_rpow_iff_p_gt_one' {p : ℝ} :
    Summable (fun n : ℕ => 1 / (n : ℝ) ^ p) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_rpow_inv_mul {p : ℝ} {α : Type*} [NormedRing α]
    (f : ℕ → α) (hf : Summable f) :
    Summable (fun n : ℕ => ((n + 1 : ℝ) ^ p)⁻¹ • f n) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_rpow_inv_mul_iff {p : ℝ} {α : Type*} [NormedRing α]
    (f : ℕ → α) (hf : Summable f) :
    (Summable fun n : ℕ => ((n : ℝ) ^ p)⁻¹ • f n) ↔ 1 < p := by
  sorry

lemma Real.summable_nat_rpow_inv_mul_real {p : ℝ} (f : ℕ → ℝ) (hf : Summable f) :
    (Summable fun n : ℕ => ((n : ℝ) ^ p)⁻¹ * f n) ↔ 1 < p := by
  sorry
