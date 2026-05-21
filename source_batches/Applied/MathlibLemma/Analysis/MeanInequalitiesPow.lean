import Mathlib

lemma Real.strict_convexOn_rpow {p : ℝ} (hp1 : 1 < p) :
    StrictConvexOn ℝ (Set.Ici (0 : ℝ)) (fun x => x ^ p) := by
  sorry

lemma Real.strictConcaveOn_rpow {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    StrictConcaveOn ℝ (Set.Ici (0 : ℝ)) (fun x => x ^ p) := by
  sorry

lemma Real.eq_of_arith_mean_eq_rpow_mean {p : ℝ} {w z : ι → ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) (hp1 : 1 < p)
    (hmean :
      ∑ i ∈ s, w i * z i = (∑ i ∈ s, w i * z i ^ p) ^ (1 / p)) :
    (∀ i j ∈ s, z i = z j) := by
  sorry

lemma Real.eq_of_pow_arith_mean_eq_arith_mean_pow {w z : ι → ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) {p : ℝ} (hp1 : 1 < p)
    (h :
      (∑ i ∈ s, w i * z i) ^ p = ∑ i ∈ s, w i * z i ^ p) :
    (∀ i j ∈ s, z i = z j) := by
  sorry

lemma Real.pow_arith_mean_strict_lt_arith_mean_pow
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p : ℝ} (hp1 : 1 < p)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry

lemma Real.monotone_rpow_mean_in_exponent
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) ≤ (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma Real.strict_mono_rpow_mean_in_exponent
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p q : ℝ} (hp1 : 1 < p) (hpq : p < q)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) < (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma Real.continuous_rpow_mean_in_exponent
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    Continuous fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma Real.hasDerivAt_log_rpow_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) {p : ℝ} (hp : p ≠ 0) :
    HasDerivAt
      (fun p => Real.log ((∑ i ∈ s, w i * z i ^ p) ^ (1 / p)))
      ( (∑ i ∈ s, w i * z i ^ p * Real.log (z i)) / (∑ i ∈ s, w i * z i ^ p)
        - Real.log (∑ i ∈ s, w i * z i ^ p) / p )
      p := by
  sorry

lemma Real.arith_mean_le_geom_mean_lim
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∑ i ∈ s, w i * z i) ≥
    Real.exp (∑ i ∈ s, w i * Real.log (z i)) := by
  sorry

lemma Real.geom_mean_eq_exp_log_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∏ i in s, z i ^ (w i)) =
      Real.exp (∑ i ∈ s, w i * Real.log (z i)) := by
  sorry

lemma Real.arith_mean_ge_geom_mean_product
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∑ i ∈ s, w i * z i) ≥ ∏ i in s, z i ^ (w i) := by
  sorry

lemma Real.geom_mean_le_harm_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    (∏ i in s, z i ^ (w i)) ≤
      (∑ i ∈ s, w i / z i)⁻¹ := by
  sorry

lemma Real.power_mean_tendsto_geom_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
      (𝓝[≠] 0) (𝓝 (Real.exp (∑ i ∈ s, w i * Real.log (z i)))) := by
  sorry

lemma Real.power_mean_tendsto_max
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hs : s.Nonempty)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
      atTop
      (𝓝 (s.sup' hs fun i => z i)) := by
  sorry

lemma Real.power_mean_tendsto_min
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hs : s.Nonempty)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ (-p)) ^ (-1 / p))
      atTop
      (𝓝 (s.inf' hs fun i => z i)) := by
  sorry

lemma Real.convexOn_nnnorm_rpow {p : ℝ} (hp1 : 1 ≤ p) :
    ConvexOn ℝ (Set.univ : Set (ℝ →L[ℝ] ℝ)) fun f =>
      ‖f‖ ^ p := by
  sorry

lemma Real.mean_inequality_norm
    (w : ι → ℝ) (f : ι → ℝ → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) {p : ℝ} (hp1 : 1 ≤ p) :
    ‖∑ i ∈ s, w i • f i‖ ^ p ≤
      ∑ i ∈ s, w i * ‖f i‖ ^ p := by
  sorry

lemma Real.mean_inequality_norm_pow
    (w : ι → ℝ) (x : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) (n : ℕ) :
    ‖∑ i ∈ s, w i * x i‖ ^ n ≤
      ∑ i ∈ s, w i * ‖x i‖ ^ n := by
  sorry

lemma Real.add_rpow_le_rpow_add_three {p : ℝ} {a b c : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hp1 : 1 ≤ p) :
    a ^ p + b ^ p + c ^ p ≤ (a + b + c) ^ p := by
  sorry

lemma Real.rpow_add_rpow_le_three {p : ℝ} {a b c : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hp1 : 1 ≤ p) :
    (a ^ p + b ^ p + c ^ p) ^ (1 / p) ≤ a + b + c := by
  sorry

lemma Real.rpow_sum_le {p : ℝ} (hp1 : 1 ≤ p)
    (x : ι → ℝ) (hx : ∀ i ∈ s, 0 ≤ x i) :
    (∑ i ∈ s, x i) ^ p ≤
      (Nat.card s : ℝ) ^ (p - 1) * ∑ i ∈ s, (x i) ^ p := by
  sorry

lemma Real.rpow_card_le_sum_rpow {p : ℝ} (hp1 : 1 ≤ p) (hs : s.Nonempty)
    (x : ι → ℝ) (hx : ∀ i ∈ s, 0 ≤ x i) :
    (Nat.card s : ℝ) * (s.inf' hs x) ^ p ≤ ∑ i ∈ s, x i ^ p := by
  sorry

lemma Real.sum_arith_mean_le_sup
    (w z : ι → ℝ) (hs : s.Nonempty)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    ∑ i ∈ s, w i * z i ≤ s.sup' hs z := by
  sorry

lemma Real.inf_le_arith_mean
    (w z : ι → ℝ) (hs : s.Nonempty)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    s.inf' hs z ≤ ∑ i ∈ s, w i * z i := by
  sorry

lemma Real.discrete_Jensen {f : ℝ → ℝ} (hf : ConvexOn ℝ (Set.Icc a b) f)
    (w z : ι → ℝ) (hs : s.Nonempty)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, z i ∈ Set.Icc a b) :
    f (∑ i ∈ s, w i * z i) ≤ ∑ i ∈ s, w i * f (z i) := by
  sorry

lemma Real.discrete_Jensen_strict {f : ℝ → ℝ}
    (hf : StrictConvexOn ℝ (Set.Icc a b) f)
    (w z : ι → ℝ) (hs : s.Nonempty)
    (hw : ∀ i ∈ s, 0 < w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, z i ∈ Set.Icc a b)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    f (∑ i ∈ s, w i * z i) < ∑ i ∈ s, w i * f (z i) := by
  sorry

lemma Real.integral_mean_inequality_pow
    {μ : MeasureTheory.Measure ℝ} {p : ℝ} (hp1 : 1 ≤ p)
    {f : ℝ → ℝ} (hf : Measurable f)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hprob : μ Set.univ = 1) :
    (∫ x, f x ∂μ) ^ p ≤ ∫ x, (f x) ^ p ∂μ := by
  sorry

lemma Real.integral_arith_mean_le_rpow_mean
    {μ : MeasureTheory.Measure ℝ} {p : ℝ} (hp1 : 1 ≤ p)
    {f : ℝ → ℝ} (hf : Measurable f)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hprob : μ Set.univ = 1) :
    ∫ x, f x ∂μ ≤ (∫ x, (f x) ^ p ∂μ) ^ (1 / p) := by
  sorry

lemma Real.integral_add_rpow_le_rpow_add
    {μ : MeasureTheory.Measure α} {p : ℝ} (hp1 : 1 ≤ p)
    {f g : α → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hg0 : ∀ᵐ x ∂μ, 0 ≤ g x) :
    ∫ x, (f x) ^ p + (g x) ^ p ∂μ ≤
      ∫ x, (f x + g x) ^ p ∂μ := by
  sorry

lemma Real.integral_rpow_add_rpow_le_add
    {μ : MeasureTheory.Measure α} {p : ℝ} (hp1 : 1 ≤ p)
    {f g : α → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hg0 : ∀ᵐ x ∂μ, 0 ≤ g x) :
    (∫ x, (f x) ^ p + (g x) ^ p ∂μ) ^ (1 / p) ≤
      ∫ x, f x + g x ∂μ := by
  sorry

lemma Real.Lp_norm_le_Lq_norm {μ : MeasureTheory.Measure α}
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q)
    {f : α → ℝ} (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.Lp.normLemmata.normLp μ f q ≤
      MeasureTheory.Lp.normLemmata.normLp μ f p := by
  sorry

lemma Real.mean_inequality_filter
    {l : Filter α} {p : ℝ} (hp1 : 1 ≤ p)
    {w : α → ℝ} {z : α → ℝ}
    (hw : ∀ᶠ x in l, 0 ≤ w x) (hz : ∀ᶠ x in l, 0 ≤ z x)
    (hw' : Tendsto (fun x => w x) l (𝓝 1)) :
    Tendsto (fun x => (w x * z x) ^ p) l (𝓝 0) → False := by
  sorry

lemma Real.convexOn_log_rpow {p : ℝ} (hp1 : 1 ≤ p) :
    ConvexOn ℝ (Set.Ioi (0 : ℝ)) (fun x => Real.log (x ^ p)) := by
  sorry

lemma Real.mean_log_rpow_le_log_mean_rpow
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) {p : ℝ} (hp1 : 1 ≤ p) :
    ∑ i ∈ s, w i * Real.log (z i ^ p) ≤
      Real.log (∑ i ∈ s, w i * z i ^ p) := by
  sorry

lemma Real.subadditive_rpow_mean {p : ℝ} (hp1 : 1 ≤ p)
    (x y : ι → ℝ) (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    (w : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) :
    (∑ i ∈ s, w i * (x i + y i) ^ p) ^ (1 / p) ≤
      (∑ i ∈ s, w i * x i ^ p) ^ (1 / p) +
        (∑ i ∈ s, w i * y i ^ p) ^ (1 / p) := by
  sorry

lemma Real.convex_on_pow_of_even (n : ℕ) (hn : Nat.Even n) :
    ConvexOn ℝ (Set.univ : Set ℝ) (fun x => x ^ n) := by
  sorry

lemma Real.concave_on_pow_of_odd_le_one
    (n : ℕ) (hn : Nat.Odd n) (hn1 : n ≤ 1) :
    ConcaveOn ℝ (Set.Icc (-1 : ℝ) 1) (fun x => x ^ n) := by
  sorry

lemma Real.zpow_arith_mean_le_arith_mean_zpow'
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hw' : ∑ i ∈ s, w i = 1) (hz : ∀ i ∈ s, z i ≠ 0)
    {m : ℤ} (hm : 1 ≤ m) :
    (∑ i ∈ s, w i * z i) ^ m ≤ ∑ i ∈ s, w i * z i ^ m := by
  sorry

lemma Real.rpow_arith_mean_le_arith_mean_rpow_strict
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 < w i)
    (hw' : ∑ i ∈ s, w i = 1) (hz : ∀ i ∈ s, 0 ≤ z i)
    {p : ℝ} (hp1 : 1 < p) (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry

lemma Real.arith_mean_le_rpow_mean_iff
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p : ℝ} (hp1 : 1 < p) :
    ∑ i ∈ s, w i * z i ≤ (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ∧
      (∑ i ∈ s, w i * z i = (∑ i ∈ s, w i * z i ^ p) ^ (1 / p)
        ↔ ∀ i j ∈ s, z i = z j) := by
  sorry

lemma Real.add_rpow_le_rpow_add_iff
    {p : ℝ} {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hp1 : 1 < p) :
    a ^ p + b ^ p ≤ (a + b) ^ p ∧
      (a ^ p + b ^ p = (a + b) ^ p ↔ a = b) := by
  sorry

lemma Real.rpow_add_le_add_rpow_iff
    {p : ℝ} {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hp0 : 0 < p) (hp1 : p < 1) :
    (a + b) ^ p ≤ a ^ p + b ^ p ∧
      ((a + b) ^ p = a ^ p + b ^ p ↔ a = b) := by
  sorry

lemma Real.sum_arith_mean_pow_le_l2_norm_sq
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) :
    (∑ i ∈ s, w i * z i) ^ 2 ≤ ∑ i ∈ s, w i * (z i) ^ 2 := by
  sorry

lemma Real.holder_inequality_finset
    {p q : ℝ} (hp1 : 1 < p) (hq1 : 1 < q) (hpq : 1 / p + 1 / q = 1)
    (x y : ι → ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i) :
    ∑ i ∈ s, x i * y i ≤
      (∑ i ∈ s, (x i) ^ p) ^ (1 / p) *
      (∑ i ∈ s, (y i) ^ q) ^ (1 / q) := by
  sorry

lemma Real.minkowski_inequality_finset
    {p : ℝ} (hp1 : 1 ≤ p)
    (x y : ι → ℝ)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i) :
    (∑ i ∈ s, (x i + y i) ^ p) ^ (1 / p) ≤
      (∑ i ∈ s, (x i) ^ p) ^ (1 / p) +
      (∑ i ∈ s, (y i) ^ p) ^ (1 / p) := by
  sorry

lemma NNReal.rpow_arith_mean_le_arith_mean_rpow_strict
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p) (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry

lemma NNReal.eq_of_rpow_mean_eq
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p)
    (h : (∑ i ∈ s, w i * z i) ^ p = ∑ i ∈ s, w i * z i ^ p) :
    ∀ i j ∈ s, z i = z j := by
  sorry

lemma NNReal.monotone_power_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) ≤
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma NNReal.strict_mono_power_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp1 : 1 < p) (hpq : p < q)
    (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) <
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma NNReal.power_mean_tendsto_sup
    (w z : ι → ℝ≥0) (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = 1) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
      atTop
      (𝓝 (s.sup' hs z)) := by
  sorry

lemma NNReal.power_mean_tendsto_inf
    (w z : ι → ℝ≥0) (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = 1) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ (-p)) ^ (-1 / p))
      atTop
      (𝓝 (s.inf' hs z)) := by
  sorry

lemma NNReal.geom_mean_le_arith_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1) :
    (∏ i in s, z i ^ (w i.toReal)) ≤
      ∑ i ∈ s, w i * z i := by
  sorry

lemma NNReal.arith_mean_le_rpow_mean_iff
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p) :
    ∑ i ∈ s, w i * z i ≤
        (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ∧
      ((∑ i ∈ s, w i * z i =
        (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
        ↔ ∀ i j ∈ s, z i = z j) := by
  sorry

lemma NNReal.rpow_add_rpow_le_three
    {p : ℝ} (a b c : ℝ≥0) (hp1 : 1 ≤ p) :
    (a ^ p + b ^ p + c ^ p) ^ (1 / p) ≤ a + b + c := by
  sorry

lemma NNReal.add_rpow_le_rpow_add_three
    {p : ℝ} (a b c : ℝ≥0) (hp1 : 1 ≤ p) :
    a ^ p + b ^ p + c ^ p ≤ (a + b + c) ^ p := by
  sorry

lemma NNReal.rpow_sum_le
    {p : ℝ} (hp1 : 1 ≤ p) (x : ι → ℝ≥0) :
    (∑ i ∈ s, x i) ^ p ≤
      (Nat.card s : ℝ≥0) ^ (p - 1) * ∑ i ∈ s, (x i) ^ p := by
  sorry

lemma NNReal.max_le_power_mean
    (z : ι → ℝ≥0) (hs : s.Nonempty) (p : ℝ) (hp1 : 1 ≤ p) :
    s.sup' hs z ≤ (∑ i ∈ s, (1 / (Nat.card s)) * z i ^ p) ^ (1 / p) := by
  sorry

lemma NNReal.power_mean_le_min
    (z : ι → ℝ≥0) (hs : s.Nonempty) (p : ℝ) (hp0 : p ≤ 0) :
    (∑ i ∈ s, (1 / (Nat.card s)) * z i ^ p) ^ (1 / p) ≤
      s.inf' hs z := by
  sorry

lemma NNReal.power_mean_antitone_neg_exponent
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp0 : p ≤ 0) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ≥
      (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) := by
  sorry

lemma NNReal.rpow_le_of_le_one_mean
    (w z : ι → ℝ≥0) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 ≤ p)
    (hmean : ∑ i ∈ s, w i * z i ≤ 1) :
    (∑ i ∈ s, w i * z i ^ p) ≤ 1 := by
  sorry

lemma ENNReal.rpow_arith_mean_le_arith_mean_rpow_strict
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1) {p : ℝ}
    (hp1 : 1 < p) (hne : ∃ i j ∈ s, z i ≠ z j) :
    (∑ i ∈ s, w i * z i) ^ p < ∑ i ∈ s, w i * z i ^ p := by
  sorry

lemma ENNReal.eq_of_rpow_mean_eq
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 < p)
    (h : (∑ i ∈ s, w i * z i) ^ p = ∑ i ∈ s, w i * z i ^ p) :
    ∀ i j ∈ s, z i = z j := by
  sorry

lemma ENNReal.power_mean_tendsto_sup
    (w z : ι → ℝ≥0∞) (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = 1) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
      atTop
      (𝓝 (s.sup' hs z)) := by
  sorry

lemma ENNReal.power_mean_tendsto_inf
    (w z : ι → ℝ≥0∞) (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = 1) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ (-p)) ^ (-1 / p))
      atTop
      (𝓝 (s.inf' hs z)) := by
  sorry

lemma ENNReal.power_mean_monotone
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q) :
    (∑ i ∈ s, w i * z i ^ q) ^ (1 / q) ≤
      (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) := by
  sorry

lemma ENNReal.add_rpow_le_rpow_add_three
    {p : ℝ} (a b c : ℝ≥0∞) (hp1 : 1 ≤ p) :
    a ^ p + b ^ p + c ^ p ≤ (a + b + c) ^ p := by
  sorry

lemma ENNReal.rpow_add_rpow_le_three
    {p : ℝ} (a b c : ℝ≥0∞) (hp1 : 1 ≤ p) :
    (a ^ p + b ^ p + c ^ p) ^ (1 / p) ≤ a + b + c := by
  sorry

lemma ENNReal.rpow_sum_le
    {p : ℝ} (hp1 : 1 ≤ p) (x : ι → ℝ≥0∞) :
    (∑ i ∈ s, x i) ^ p ≤
      (Nat.card s : ℝ≥0∞) ^ (p - 1) * ∑ i ∈ s, (x i) ^ p := by
  sorry

lemma ENNReal.rpow_le_of_le_one_mean
    (w z : ι → ℝ≥0∞) (hw' : ∑ i ∈ s, w i = 1)
    {p : ℝ} (hp1 : 1 ≤ p)
    (hmean : ∑ i ∈ s, w i * z i ≤ 1) :
    (∑ i ∈ s, w i * z i ^ p) ≤ 1 := by
  sorry

lemma Real.mean_inequality_matrix_row
    {n m : ℕ} (A : Matrix (Fin n) (Fin m) ℝ)
    (w : Fin n → ℝ) (z : Fin m → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hw' : ∑ i, w i = 1)
    (hz : ∀ j, 0 ≤ z j) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ j, z j * (∑ i, w i * A i j)) ^ p ≤
      ∑ j, z j * (∑ i, w i * (A i j) ^ p) := by
  sorry

lemma Real.mean_inequality_matrix_col
    {n m : ℕ} (A : Matrix (Fin n) (Fin m) ℝ)
    (w : Fin m → ℝ) (z : Fin n → ℝ)
    (hw : ∀ j, 0 ≤ w j) (hw' : ∑ j, w j = 1)
    (hz : ∀ i, 0 ≤ z i) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ i, z i * (∑ j, w j * A i j)) ^ p ≤
      ∑ i, z i * (∑ j, w j * (A i j) ^ p) := by
  sorry

lemma Real.Lp_seminorm_le_Lq_seminorm
    {p q : ℝ} (hp1 : 1 ≤ p) (hpq : p ≤ q)
    {x : ℝ} :
    |x| ^ q ≤ |x| ^ p + 1 := by
  sorry

lemma Real.norm_rpow_le_rpow_norm {p : ℝ} (x : ℝ) (hp : 1 ≤ p) :
    ‖x‖ ^ p ≤ (‖x‖ + 1) ^ p := by
  sorry

lemma Real.arith_mean_le_rpow_mean_mul
    (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    {p : ℝ} (hp1 : 1 ≤ p) :
    ∑ i ∈ s, w i * (x i * y i) ≤
      ((∑ i ∈ s, w i * x i ^ p) ^ (1 / p)) *
      ((∑ i ∈ s, w i * y i ^ p) ^ (1 / p)) := by
  sorry

lemma Real.rpow_mean_le_mean_rpow_add
    (w z : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ i ∈ s, w i * z i ^ p) ^ (1 / p) ≤
      ∑ i ∈ s, w i * z i + 1 := by
  sorry

lemma Real.arith_mean_le_geom_mean_of_prod_eq_one
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hs : s.Nonempty) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i)
    (hprod : ∏ i in s, z i ^ (w i) = 1) :
    ∑ i ∈ s, w i * z i ≥ 1 := by
  sorry

lemma Real.geom_mean_le_arith_mean_of_sum_eq_one
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hs : s.Nonempty) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i)
    (hsum : ∑ i ∈ s, w i * z i = 1) :
    ∏ i in s, z i ^ (w i) ≤ 1 := by
  sorry