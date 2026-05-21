import Mathlib

/-! 1. Variants / complements around AM-GM and Jensen-style results -/

theorem Real.geom_mean_le_arith_mean_weighted_strict_of_exists_lt
    {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i)
    (hstrict : ∃ i ∈ s, ∃ j ∈ s, z i < z j) :
    ∏ i ∈ s, z i ^ w i < ∑ i ∈ s, w i * z i := by
  sorry

theorem Real.geom_mean_le_arith_mean_weighted_of_nonempty
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ^ w i ≤ ∑ i ∈ s, w i * z i := by
  sorry

theorem Real.arith_mean_le_arith_mean_of_le
    {ι : Type*} (s : Finset ι) (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * y i := by
  sorry

theorem Real.geom_mean_mono_weighted
    {ι : Type*} (s : Finset ι) (w : ι → ℝ)
    {x y : ι → ℝ} (hw : ∀ i ∈ s, 0 ≤ w i)
    (hwsum : ∑ i ∈ s, w i = 1)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∏ i ∈ s, x i ^ w i ≤ ∏ i ∈ s, y i ^ w i := by
  sorry

theorem Real.geom_mean_le_max_weighted
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ^ w i ≤ s.sup fun i => z i := by
  sorry

theorem Real.min_le_geom_mean_weighted
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    s.inf (fun i => z i) ≤ ∏ i ∈ s, z i ^ w i := by
  sorry

theorem Real.geom_mean_le_arith_mean_weighted_on_univ
    (ι : Type*) [Fintype ι]
    (w z : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hwsum : ∑ i, w i = 1)
    (hz : ∀ i, 0 ≤ z i) :
    ∏ i, z i ^ w i ≤ ∑ i, w i * z i := by
  sorry

theorem Real.geom_mean_le_arith_mean_weighted_const_weight
    {ι : Type*} (s : Finset ι) (z : ι → ℝ)
    (hs : s.Nonempty) (hz : ∀ i ∈ s, 0 ≤ z i) :
    (∏ i ∈ s, z i) ^ (1 / (s.card : ℝ)) ≤
      (∑ i ∈ s, z i) / (s.card : ℝ) := by
  sorry

theorem Real.strict_convexOn_log_Ioi :
    StrictConvexOn ℝ (Set.Ioi (0 : ℝ)) Real.log := by
  sorry

theorem Real.geom_mean_log_le_log_arith_mean_weighted
    {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    ∑ i ∈ s, w i * Real.log (z i) ≤
      Real.log (∑ i ∈ s, w i * z i) := by
  sorry

theorem Real.geom_mean_le_Lp_mean
    {ι : Type*} (s : Finset ι) (p : ℝ)
    (hp : 0 < p) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ^ w i ≤
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

/-! 2. Harmonic mean vs arithmetic / geometric, equality characterizations -/

theorem Real.harm_mean_le_arith_mean_weighted
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∑ i ∈ s, w i / z i)⁻¹ ≤ ∑ i ∈ s, w i * z i := by
  sorry

theorem Real.harm_mean_le_arith_mean_weighted_iff_eq
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∑ i ∈ s, w i / z i)⁻¹ = ∑ i ∈ s, w i * z i
      ↔ ∀ i ∈ s, z i = ∑ j ∈ s, w j * z j := by
  sorry

theorem Real.harm_mean_le_geom_mean_weighted_iff_eq
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∑ i ∈ s, w i / z i)⁻¹ = ∏ i ∈ s, z i ^ w i
      ↔ ∀ i ∈ s, z i = ∑ j ∈ s, w j * z j := by
  sorry

/-! 3. Young inequality: monotonicity and equality cases -/

theorem Real.young_inequality_eq_iff
    {a b p q : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hpq : p.HolderConjugate q) :
    a * b = a ^ p / p + b ^ q / q ↔
      a ^ p = b ^ q := by
  sorry

theorem Real.young_inequality_strict
    {a b p q : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hpq : p.HolderConjugate q) (hne : a ^ p ≠ b ^ q) :
    a * b < a ^ p / p + b ^ q / q := by
  sorry

theorem Real.young_inequality_mono_left
    {a₁ a₂ b p q : ℝ}
    (h : a₁ ≤ a₂) (hb : 0 ≤ b) (hpq : p.HolderConjugate q)
    (ha₁ : 0 ≤ a₁) (ha₂ : 0 ≤ a₂) :
    a₁ * b - (a₁ ^ p / p + b ^ q / q)
      ≤ a₂ * b - (a₂ ^ p / p + b ^ q / q) := by
  sorry

theorem Real.young_inequality_Lp_Lq_bound
    {a b : ℝ} {p q : ℝ} (hpq : p.HolderConjugate q) :
    |a * b| ≤ (|a| ^ p / p + |b| ^ q / q) := by
  sorry

/-! 4. Hölder inequality: variants, equality conditions, vector-space style -/

theorem Real.holder_eq_iff
    {ι : Type*} (s : Finset ι) {p q : ℝ}
    (hpq : p.HolderConjugate q)
    (f g : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i)
    (hg : ∀ i ∈ s, 0 ≤ g i) :
    (∑ i ∈ s, f i * g i) =
      (∑ i ∈ s, f i ^ p) ^ (1 / p) *
      (∑ i ∈ s, g i ^ q) ^ (1 / q)
      ↔
      (∃ c ≥ 0, ∀ i ∈ s, g i = c * f i ^ (p - 1)) := by
  sorry

theorem Real.inner_le_Lp_mul_Lq_zero_iff
    {ι : Type*} (s : Finset ι) {p q : ℝ}
    (hpq : p.HolderConjugate q)
    (f g : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i)
    (hg : ∀ i ∈ s, 0 ≤ g i) :
    (∑ i ∈ s, f i * g i) = 0
      ↔ (∀ i ∈ s, f i = 0) ∨ (∀ i ∈ s, g i = 0) := by
  sorry

theorem Real.inner_le_Lp_mul_Lq_scaled
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q) (c d : ℝ) :
    ∑ i ∈ s, (c * f i) * (d * g i)
      ≤ |c| * |d| *
        (∑ i ∈ s, |f i| ^ p) ^ (1 / p) *
        (∑ i ∈ s, |g i| ^ q) ^ (1 / q) := by
  sorry

theorem Real.inner_le_Lp_mul_Lq_indicator
    {ι : Type*} [DecidableEq ι] (s t : Finset ι)
    (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q) :
    ∑ i ∈ s, (if i ∈ t then f i else 0) * g i
      ≤ (∑ i ∈ s, |if i ∈ t then f i else 0| ^ p) ^ (1 / p) *
        (∑ i ∈ s, |g i| ^ q) ^ (1 / q) := by
  sorry

theorem Real.inner_le_Lp_mul_Lq_union
    {ι : Type*} [DecidableEq ι]
    (s t : Finset ι) (f g : ι → ℝ)
    {p q : ℝ} (hpq : p.HolderConjugate q) :
    ∑ i ∈ (s ∪ t), f i * g i
      ≤ (∑ i ∈ (s ∪ t), |f i| ^ p) ^ (1 / p) *
        (∑ i ∈ (s ∪ t), |g i| ^ q) ^ (1 / q) := by
  sorry

theorem Real.inner_le_Lp_mul_Lq_subtype
    {ι : Type*} (s : Finset ι)
    (t : Set ι) [DecidablePred (fun i => i ∈ t)]
    (f g : ι → ℝ) {p q : ℝ} (hpq : p.HolderConjugate q) :
    ∑ i ∈ s, f i * g i =
      ∑ i in s.filter (fun i => i ∈ t),
        f i * g i
      + ∑ i in s.filter (fun i => i ∉ t),
        f i * g i := by
  sorry

/-! 5. Minkowski inequality: equality, versions in ℝ≥0, ℝ≥0∞, sequences -/

theorem Real.Lp_add_eq_iff
    {ι : Type*} (s : Finset ι) (f g : ι → ℝ)
    {p : ℝ} (hp : 1 < p) :
    (∑ i ∈ s, |f i + g i| ^ p) ^ (1 / p) =
      (∑ i ∈ s, |f i| ^ p) ^ (1 / p) +
      (∑ i ∈ s, |g i| ^ p) ^ (1 / p)
      ↔
      (∃ c ≥ 0, ∀ i ∈ s, g i = c * f i
        ∨ f i = 0 ∧ g i = 0) := by
  sorry

theorem NNReal.Lp_add_eq_iff
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ≥0) {p : ℝ}
    (hp : 1 < p) :
    (∑ i ∈ s, (f i + g i) ^ p) ^ (1 / p) =
      (∑ i ∈ s, f i ^ p) ^ (1 / p) +
      (∑ i ∈ s, g i ^ p) ^ (1 / p)
      ↔
      (∃ c, ∀ i ∈ s, g i = c * f i
        ∨ f i = 0 ∧ g i = 0) := by
  sorry

theorem ENNReal.Lp_add_eq_iff
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ≥0∞) {p : ℝ}
    (hp : 1 < p) :
    (∑ i ∈ s, (f i + g i) ^ p) ^ (1 / p) =
      (∑ i ∈ s, f i ^ p) ^ (1 / p) +
      (∑ i ∈ s, g i ^ p) ^ (1 / p)
      ↔
      (∃ c, ∀ i ∈ s, g i = c * f i
        ∨ f i = 0 ∧ g i = 0) := by
  sorry

theorem NNReal.Lp_add_le_pairwise
    {ι : Type*} (s : Finset ι) (f g h : ι → ℝ≥0)
    {p : ℝ} (hp : 1 ≤ p)
    (hf : ∀ i ∈ s, f i ≤ g i + h i) :
    (∑ i ∈ s, f i ^ p) ^ (1 / p)
      ≤ (∑ i ∈ s, g i ^ p) ^ (1 / p) +
        (∑ i ∈ s, h i ^ p) ^ (1 / p) := by
  sorry

theorem Real.Lp_add_le_pairwise
    {ι : Type*} (s : Finset ι) (f g h : ι → ℝ)
    {p : ℝ} (hp : 1 ≤ p)
    (hf : ∀ i ∈ s, |f i| ≤ |g i| + |h i|) :
    (∑ i ∈ s, |f i| ^ p) ^ (1 / p)
      ≤ (∑ i ∈ s, |g i| ^ p) ^ (1 / p) +
        (∑ i ∈ s, |h i| ^ p) ^ (1 / p) := by
  sorry

theorem ENNReal.Lp_add_le_pairwise
    {ι : Type*} (s : Finset ι) (f g h : ι → ℝ≥0∞)
    {p : ℝ} (hp : 1 ≤ p)
    (hf : ∀ i ∈ s, f i ≤ g i + h i) :
    (∑ i ∈ s, f i ^ p) ^ (1 / p)
      ≤ (∑ i ∈ s, g i ^ p) ^ (1 / p) +
        (∑ i ∈ s, h i ^ p) ^ (1 / p) := by
  sorry

/-! 6. Lᵖ vs Lᵠ comparisons (power means, monotonicity) -/

theorem Real.Lp_le_Lq_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    {p q : ℝ} (hp : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, |f i| ^ q) ^ (1 / q)
      ≤ (∑ i ∈ s, |f i| ^ p) ^ (1 / p) := by
  sorry

theorem NNReal.Lp_le_Lq_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0)
    {p q : ℝ} (hp : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, f i ^ q) ^ (1 / q)
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / p) := by
  sorry

theorem ENNReal.Lp_le_Lq_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0∞)
    {p q : ℝ} (hp : 1 ≤ p) (hpq : p ≤ q)
    (hf : ∀ i ∈ s, f i < ⊤) :
    (∑ i ∈ s, f i ^ q) ^ (1 / q)
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / p) := by
  sorry

theorem Real.powerMean_mono_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) {p q : ℝ}
    (hqp : q ≤ p) :
    (∑ i ∈ s, f i ^ p) ^ (1 / p)
      ≤ (∑ i ∈ s, f i ^ q) ^ (1 / q) := by
  sorry

/-! 7. Expectations (`Finset.expect`) combined with Lᵖ and Hölder -/

theorem Real.expect_mul_le_Lp_Lq
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q) :
    𝔼 i ∈ s, f i * g i
      ≤ (𝔼 i ∈ s, |f i| ^ p) ^ (1 / p) *
        (𝔼 i ∈ s, |g i| ^ q) ^ (1 / q) := by
  sorry

theorem Real.expect_abs_le_Lp
    {ι : Type*} (s : Finset ι)
    (f : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p) :
    𝔼 i ∈ s, |f i| ≤
      (𝔼 i ∈ s, |f i| ^ p) ^ (1 / p) := by
  sorry

theorem Real.expect_pow_le_pow_expect
    {ι : Type*} (s : Finset ι)
    (f : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p) (hf : ∀ i ∈ s, 0 ≤ f i) :
    𝔼 i ∈ s, f i ^ p
      ≥ (𝔼 i ∈ s, f i) ^ p := by
  sorry

theorem Real.expect_geometric_mean_le_expect_arith_mean
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i) :
    (∏ i ∈ s, f i) ^ (1 / (s.card : ℝ))
      ≤ 𝔼 i ∈ s, f i := by
  sorry

theorem Real.expect_log_le_log_expect
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) (hf : ∀ i ∈ s, 0 < f i) :
    𝔼 i ∈ s, Real.log (f i)
      ≤ Real.log (𝔼 i ∈ s, f i) := by
  sorry

/-! 8. Inequalities for `tsum` versions in ℝ, NNReal, ENNReal -/

theorem Real.inner_le_Lp_mul_Lq_tsum
    {ι : Type*} (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q)
    (hf : Summable fun i => |f i| ^ p)
    (hg : Summable fun i => |g i| ^ q) :
    Summable (fun i => f i * g i) ∧
      ∑' i, f i * g i
        ≤ (∑' i, |f i| ^ p) ^ (1 / p) *
          (∑' i, |g i| ^ q) ^ (1 / q) := by
  sorry

theorem Real.summable_mul_of_Lp_Lq
    {ι : Type*} (f g : ι → ℝ) {p q : ℝ}
    (hpq : p.HolderConjugate q)
    (hf : Summable fun i => |f i| ^ p)
    (hg : Summable fun i => |g i| ^ q) :
    Summable fun i => f i * g i := by
  sorry

theorem Real.Lp_add_le_tsum
    {ι : Type*} (f g : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p)
    (hf : Summable fun i => |f i| ^ p)
    (hg : Summable fun i => |g i| ^ p) :
    (Summable fun i => |f i + g i| ^ p) ∧
      (∑' i, |f i + g i| ^ p) ^ (1 / p)
        ≤ (∑' i, |f i| ^ p) ^ (1 / p)
          + (∑' i, |g i| ^ p) ^ (1 / p) := by
  sorry

theorem Real.Lp_add_le_tsum'
    {ι : Type*} (f g : ι → ℝ) {p : ℝ}
    (hp : 1 ≤ p)
    (hf : Summable fun i => |f i| ^ p)
    (hg : Summable fun i => |g i| ^ p) :
    (∑' i, |f i + g i| ^ p) ^ (1 / p)
      ≤ (∑' i, |f i| ^ p) ^ (1 / p)
        + (∑' i, |g i| ^ p) ^ (1 / p) := by
  sorry

theorem ENNReal.inner_le_Lp_mul_Lq_tsum
    {ι : Type*} (f g : ι → ℝ≥0∞)
    {p q : ℝ} (hpq : p.HolderConjugate q)
    (hf : Summable fun i => (f i) ^ p)
    (hg : Summable fun i => (g i) ^ q) :
    (Summable fun i => f i * g i) ∧
      ∑' i, f i * g i
        ≤ (∑' i, f i ^ p) ^ (1 / p) *
          (∑' i, g i ^ q) ^ (1 / q) := by
  sorry

theorem ENNReal.Lp_add_le_tsum
    {ι : Type*} (f g : ι → ℝ≥0∞)
    {p : ℝ} (hp : 1 ≤ p)
    (hf : Summable fun i => f i ^ p)
    (hg : Summable fun i => g i ^ p) :
    (Summable fun i => (f i + g i) ^ p) ∧
      (∑' i, (f i + g i) ^ p) ^ (1 / p)
        ≤ (∑' i, f i ^ p) ^ (1 / p)
          + (∑' i, g i ^ p) ^ (1 / p) := by
  sorry

/-! 9. Misc: norms of vectors in ℝⁿ and comparison to sup norm -/

theorem Real.Lp_le_L∞_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    {p : ℝ} (hp : 1 ≤ p) :
    (∑ i ∈ s, |f i| ^ p) ^ (1 / p)
      ≤ (s.sup fun i => |f i|) *
        (s.card : ℝ) ^ (1 / p) := by
  sorry

theorem Real.L∞_le_Lp_finset
    {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (f : ι → ℝ) {p : ℝ} (hp : 1 ≤ p) :
    s.sup (fun i => |f i|)
      ≤ (∑ i ∈ s, |f i| ^ p) ^ (1 / p) := by
  sorry

/-! 10. Further small generic inequalities that could be useful elsewhere -/

theorem NNReal.geom_mean_le_rpow_mean
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0)
    (hs : s.Nonempty) (p : ℝ) (hp : 0 < p) :
    (∏ i ∈ s, f i) ^ (1 / (s.card : ℝ))
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / (p * (s.card : ℝ))) := by
  sorry

theorem Real.sum_mul_le_L1_L∞
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) :
    ∑ i ∈ s, |f i * g i|
      ≤ (∑ i ∈ s, |f i|) *
        (s.sup fun i => |g i|) := by
  sorry

theorem Real.sum_mul_le_L2_L2
    {ι : Type*} (s : Finset ι)
    (f g : ι → ℝ) :
    ∑ i ∈ s, |f i * g i|
      ≤ (∑ i ∈ s, f i ^ 2) ^ (1 / 2) *
        (∑ i ∈ s, g i ^ 2) ^ (1 / 2) := by
  sorry

theorem Real.geom_mean_eq_arith_mean_weighted_iff_pairwise_eq
    {ι : Type*} (s : Finset ι) (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∏ i ∈ s, z i ^ w i = ∑ i ∈ s, w i * z i
      ↔ ∀ i ∈ s, ∀ j ∈ s, w i ≠ 0 → w j ≠ 0 → z i = z j := by
  sorry

theorem Real.geom_mean_le_arith_mean_weighted_map
    {ι κ : Type*}
    (s : Finset ι) (e : ι ↪ κ) (w : κ → ℝ) (z : κ → ℝ)
    (hw : ∀ i ∈ s.image e, 0 ≤ w i)
    (hwsum : ∑ i ∈ s.image e, w i = 1)
    (hz : ∀ i ∈ s.image e, 0 ≤ z i) :
    ∏ i ∈ s, z (e i) ^ w (e i)
      ≤ ∑ i ∈ s, w (e i) * z (e i) := by
  sorry

theorem Real.young_inequality_matrix
    {m n : ℕ} (A B : Fin m → Fin n → ℝ)
    {p q : ℝ} (hpq : p.HolderConjugate q) :
    (∑ i, ∑ j, A i j * B i j)
      ≤ (∑ i, ∑ j, |A i j| ^ p) ^ (1 / p) *
        (∑ i, ∑ j, |B i j| ^ q) ^ (1 / q) := by
  sorry