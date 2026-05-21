import Mathlib

lemma Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  sorry

lemma Real.log_natCast_succ (n : ℕ) :
    Real.log (Nat.succ n) = Real.log (n + 1) := by
  sorry

lemma Real.log_natCast_mul (m n : ℕ) (hm : m ≠ 0) (hn : n ≠ 0) :
    Real.log (m * n : ℝ) = Real.log (m : ℝ) + Real.log (n : ℝ) := by
  sorry

lemma Real.log_natCast_lt_log_natCast {m n : ℕ} (hm : 0 < m) (h : m < n) :
    Real.log (m : ℝ) < Real.log (n : ℝ) := by
  sorry

lemma Real.log_natCast_le_log_natCast {m n : ℕ} (hm : 0 < m) (h : m ≤ n) :
    Real.log (m : ℝ) ≤ Real.log (n : ℝ) := by
  sorry

lemma Real.log_intCast_abs (z : ℤ) :
    Real.log (|z| : ℝ) = Real.log (z : ℝ) := by
  sorry

lemma Real.log_intCast_pos {z : ℤ} (hz : 1 < z) :
    0 < Real.log (z : ℝ) := by
  sorry

lemma Real.log_intCast_lt_log_intCast {m n : ℤ} (hm : 0 < m) (h : m < n) :
    Real.log (m : ℝ) < Real.log (n : ℝ) := by
  sorry

lemma Real.log_intCast_le_log_intCast {m n : ℤ} (hm : 0 < m) (h : m ≤ n) :
    Real.log (m : ℝ) ≤ Real.log (n : ℝ) := by
  sorry

lemma Real.log_le_log_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x ≤ y) (hx₀ : x ≠ 0) (hy₀ : y ≠ 0) :
    Real.log x ≤ Real.log y := by
  sorry

lemma Real.log_lt_log_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x < y) (hx₀ : x ≠ 0) (hy₀ : y ≠ 0) :
    Real.log x < Real.log y := by
  sorry

lemma Real.log_mul_le_add_log_add_log {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x * y) ≤ Real.log x + Real.log y := by
  sorry

lemma Real.log_mul_ge_add_log_add_log {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    Real.log (x * y) ≥ Real.log x + Real.log y := by
  sorry

lemma Real.log_pow_le (x : ℝ) {n : ℕ} (hx : 0 ≤ x) (hn : 1 ≤ n) :
    Real.log (x ^ n) ≤ n * Real.log x := by
  sorry

lemma Real.log_pow_ge (x : ℝ) {n : ℕ} (hx : 1 ≤ x) :
    Real.log (x ^ n) ≥ n * Real.log x := by
  sorry

lemma Real.log_sq (x : ℝ) :
    Real.log (x ^ 2) = (2 : ℝ) * Real.log x := by
  sorry

lemma Real.log_mul_self {x : ℝ} (hx : x ≠ 0) :
    Real.log (x * x) = 2 * Real.log x := by
  sorry

lemma Real.log_abs_mul (x y : ℝ) :
    Real.log |x * y| = Real.log |x| + Real.log |y| := by
  sorry

lemma Real.log_abs_div (x y : ℝ) :
    Real.log |x / y| = Real.log |x| - Real.log |y| := by
  sorry

lemma Real.log_abs_inv (x : ℝ) :
    Real.log |x⁻¹| = - Real.log |x| := by
  sorry

lemma Real.log_inv' {x : ℝ} (hx : x ≠ 0) :
    Real.log (1 / x) = - Real.log x := by
  sorry

lemma Real.log_div_self' {x : ℝ} (hx : x ≠ 0) :
    Real.log (x / x) = 0 := by
  sorry

lemma Real.log_le_log_of_abs_le_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| ≤ |y|) :
    Real.log |x| ≤ Real.log |y| := by
  sorry

lemma Real.log_lt_log_of_abs_lt_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| < |y|) :
    Real.log |x| < Real.log |y| := by
  sorry

lemma Real.log_comp_abs (x : ℝ) :
    Real.log (Real.abs x) = Real.log x := by
  sorry

lemma Real.log_abs_nonneg (x : ℝ) :
    0 ≤ Real.log |x| := by
  sorry

lemma Real.log_abs_pos {x : ℝ} (hx : |x| > 1) :
    0 < Real.log |x| := by
  sorry

lemma Real.log_abs_neg_iff (x : ℝ) (hx : x ≠ 0) :
    Real.log |x| < 0 ↔ |x| < 1 := by
  sorry

lemma Real.log_abs_nonpos_iff (x : ℝ) (hx : x ≠ 0) :
    Real.log |x| ≤ 0 ↔ |x| ≤ 1 := by
  sorry

lemma Real.log_monotoneOn_Ioi : MonotoneOn Real.log (Set.Ioi (0 : ℝ)) := by
  sorry

lemma Real.log_strictMono : StrictMono fun x : {x : ℝ // 0 < x} => Real.log x := by
  sorry

lemma Real.log_antitoneOn_Iio : AntitoneOn Real.log (Set.Iio (0 : ℝ)) := by
  sorry

lemma Real.log_injOn_Ioi : Set.InjOn Real.log (Set.Ioi (0 : ℝ)) := by
  sorry

lemma Real.log_injOn_Iio : Set.InjOn Real.log (Set.Iio (0 : ℝ)) := by
  sorry

lemma Real.log_sub_log {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    Real.log x - Real.log y = Real.log (x / y) := by
  sorry

lemma Real.log_add_log {x y : ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    Real.log x + Real.log y = Real.log (x * y) := by
  sorry

lemma Real.log_div_le_log (x : ℝ) {y : ℝ} (hy : 0 < y) :
    Real.log (x / y) ≤ Real.log x := by
  sorry

lemma Real.log_div_ge_log (x : ℝ) {y : ℝ} (hy : 1 ≤ y) (hx : 0 < x) :
    Real.log (x / y) ≥ Real.log x - Real.log y := by
  sorry

lemma Real.log_le_log_add (x : ℝ) {y : ℝ} (hy : 0 ≤ y) (hx : 0 < x) :
    Real.log x ≤ Real.log (x + y) := by
  sorry

lemma Real.log_lt_log_add {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x < Real.log (x + y) := by
  sorry

lemma Real.log_add_lt_log_add {x y z : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hxy : x < y) :
    Real.log (x + z) < Real.log (y + z) := by
  sorry

lemma Real.log_add_le_log_add {x y z : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 ≤ z) (hxy : x ≤ y) :
    Real.log (x + z) ≤ Real.log (y + z) := by
  sorry

lemma Real.log_nat_factorial (n : ℕ) :
    Real.log (Nat.factorial n : ℝ) =
      (Nat.factorization (Nat.factorial n)).sum
        (fun p t => t * Real.log p) := by
  sorry

lemma Real.log_factorial_le (n : ℕ) :
    Real.log (Nat.factorial n : ℝ) ≤ ∑ k in Finset.range n.succ, Real.log (k + 1 : ℝ) := by
  sorry

lemma Real.log_prod_le_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 1 ≤ f a) :
    Real.log (∏ a in s, f a) ≤ ∑ a in s, Real.log (f a) := by
  sorry

lemma Real.log_prod_ge_sum_log {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 0 < f a) :
    Real.log (∏ a in s, f a) = ∑ a in s, Real.log (f a) := by
  sorry

lemma Real.log_prod_abs {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, f a ≠ 0) :
    Real.log |∏ a in s, f a| = ∑ a in s, Real.log |f a| := by
  sorry

lemma Real.log_sum_le {α : Type*} (s : Finset α) (f : α → ℝ)
    (hpos : ∀ a ∈ s, 0 < f a) :
    Real.log (∑ a in s, f a) ≤
      Real.log (s.card) + Real.log (∏ a in s, f a) := by
  sorry

lemma Real.log_le_log_iff' {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x ≤ Real.log y ↔ x ≤ y := by
  sorry

lemma Real.log_strictAntiOn_Iio :
    StrictAntiOn Real.log (Set.Iio (0 : ℝ)) := by
  sorry

lemma Real.log_image_Ioi : Real.log '' Set.Ioi (0 : ℝ) = Set.univ := by
  sorry

lemma Real.log_image_Iio : Real.log '' Set.Iio (0 : ℝ) = Set.univ := by
  sorry

lemma Real.log_surjOn_Ioi : Set.SurjOn Real.log (Set.Ioi (0 : ℝ)) Set.univ := by
  sorry

lemma Real.log_surjOn_Iio : Set.SurjOn Real.log (Set.Iio (0 : ℝ)) Set.univ := by
  sorry

lemma Real.log_eq_log_iff {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x = Real.log y ↔ x = y := by
  sorry

lemma Real.log_injOn_Icc (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    Set.InjOn Real.log (Set.Icc a b) := by
  sorry

lemma Real.log_mapsTo_Ioi (s : Set ℝ) :
    Set.MapsTo Real.log (s ∩ Set.Ioi 0) Set.univ := by
  sorry

lemma Real.tendsto_log_atTop_iff {l : Filter ℝ} :
    Tendsto Real.log l Filter.atTop ↔
      Tendsto (fun x => Real.exp x) Filter.atTop l := by
  sorry

lemma Real.tendsto_log_atTop_iff_coe :
    Tendsto (fun x : ℝ => Real.log x) Filter.atTop Filter.atTop ↔
      Tendsto (fun x : ℝ => x) (Filter.comap Real.exp Filter.atTop) Filter.atTop := by
  sorry

lemma Real.tendsto_log_atTop_iff_mul {f : ℝ → ℝ} :
    Tendsto (fun x => Real.log (f x)) Filter.atTop Filter.atTop ↔
      Tendsto (fun x => f x) Filter.atTop Filter.atTop := by
  sorry

lemma Real.tendsto_log_atBot_nhdsWithin_pos :
    Tendsto Real.log (Filter.nhdsWithin (0 : ℝ) (Set.Ioi 0)) Filter.atBot := by
  sorry

lemma Real.tendsto_log_atBot_nhdsWithin_neg :
    Tendsto Real.log (Filter.nhdsWithin (0 : ℝ) (Set.Iio 0)) Filter.atBot := by
  sorry

lemma Real.tendsto_log_atBot_nhds_zero :
    Tendsto Real.log (Filter.nhdsWithin (0 : ℝ) {0}ᶜ) Filter.atBot := by
  sorry

lemma Real.log_tendsto_atTop_iff {f : ℝ → ℝ} :
    Tendsto f Filter.atTop Filter.atTop →
    Tendsto (fun x => Real.log (f x)) Filter.atTop Filter.atTop := by
  sorry

lemma Real.log_tendsto_atBot_iff {f : ℝ → ℝ} :
    Tendsto f (Filter.nhdsWithin 0 {0}ᶜ) Filter.atBot →
    Tendsto (fun x => Real.log (f x)) (Filter.nhdsWithin 0 {0}ᶜ) Filter.atBot := by
  sorry

lemma Real.differentiable_log :
    DifferentiableOn ℝ Real.log ({0}ᶜ) := by
  sorry

lemma Real.hasDerivAt_log {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt Real.log (1 / x) x := by
  sorry

lemma Real.hasDerivAt_log' {x : ℝ} (hx : 0 < x) :
    HasDerivAt Real.log (1 / x) x := by
  sorry

lemma Real.hasDerivAt_log_comp {f : ℝ → ℝ} {x : ℝ}
    (hf : HasDerivAt f f' x) (hx : f x ≠ 0) :
    HasDerivAt (fun t => Real.log (f t)) (f' / f x) x := by
  sorry

lemma Real.deriv_log (x : ℝ) (hx : x ≠ 0) :
    deriv Real.log x = 1 / x := by
  sorry

lemma Real.deriv_log' {x : ℝ} (hx : 0 < x) :
    deriv Real.log x = 1 / x := by
  sorry

lemma Real.deriv_log_comp {f : ℝ → ℝ} (hf : Differentiable ℝ f)
    (h₀ : ∀ x, f x ≠ 0) :
    deriv (fun x => Real.log (f x)) =
      fun x => deriv f x / f x := by
  sorry

lemma Real.continuous_log_abs :
    Continuous fun x : ℝ => Real.log |x| := by
  sorry

lemma Real.continuousAt_log_abs {x : ℝ} (hx : x ≠ 0) :
    ContinuousAt (fun t => Real.log |t|) x := by
  sorry

lemma Real.measurable_log :
    Measurable Real.log := by
  sorry

lemma Real.aestronglyMeasurable_log {α} [MeasureTheory.MeasurableSpace α]
    {f : α → ℝ} (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (h₀ : ∀ᵐ x ∂μ, f x ≠ 0) :
    MeasureTheory.AEStronglyMeasurable (fun x => Real.log (f x)) μ := by
  sorry

lemma Real.integrable_on_log_Icc_one {a b : ℝ}
    (h₁ : 1 ≤ a) (h₂ : a < b) :
    MeasureTheory.IntegrableOn Real.log (Set.Icc a b) := by
  sorry

lemma Real.integrable_on_log_Icc {a b : ℝ}
    (ha : 0 < a) (hb : a < b) :
    MeasureTheory.IntegrableOn Real.log (Set.Icc a b) := by
  sorry

lemma Real.isBigO_log_id_atTop :
    Real.log =O[Filter.atTop] (fun x : ℝ => x) := by
  sorry

lemma Real.isLittleO_log_pow_atTop (n : ℕ) :
    Real.log =o[Filter.atTop] (fun x : ℝ => x ^ n) := by
  sorry

lemma Real.isLittleO_log_exp_atTop :
    Real.log =o[Filter.atTop] (fun x : ℝ => Real.exp x) := by
  sorry

lemma Real.log_add_one_asymptotics :
    (fun x : ℝ => Real.log (x + 1) - Real.log x) =o[Filter.atTop] (fun _ => 1) := by
  sorry

lemma Real.log_comp_pow (x : ℝ) (n : ℕ) :
    Real.log (x ^ n) = (n : ℝ) * Real.log x := by
  sorry

lemma Real.log_npow (x : ℝ) (n : ℕ) :
    Real.log (Nat.iterate (fun y => y * x) n 1) =
      Real.log (x ^ n) := by
  sorry

lemma Real.log_real_toNNReal (x : ℝ) (hx : 0 ≤ x) :
    Real.log (Real.toNNReal x) = Real.log x := by
  sorry

lemma Real.log_coeNNReal (x : ℝ≥0) :
    Real.log (x : ℝ) = Real.log x := by
  sorry

lemma Real.monotone_log_on_Icc {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    MonotoneOn Real.log (Set.Icc a b) := by
  sorry

lemma Real.log_increasing_on_ge_one :
    MonotoneOn Real.log (Set.Ici (1 : ℝ)) := by
  sorry

lemma Real.log_nonpositive_on_unitInterval :
    ∀ x ∈ Set.Icc (0 : ℝ) 1, Real.log x ≤ 0 := by
  sorry

lemma Real.log_nonnegative_on_ge_one :
    ∀ x ∈ Set.Ici (1 : ℝ), 0 ≤ Real.log x := by
  sorry

lemma Real.log_pos_on_gt_one :
    ∀ x ∈ Set.Ioi (1 : ℝ), 0 < Real.log x := by
  sorry

lemma Real.log_neg_on_between_zero_one :
    ∀ x ∈ Set.Ioo (0 : ℝ) 1, Real.log x < 0 := by
  sorry

lemma Real.log_one_div (x : ℝ) (hx : x ≠ 0) :
    Real.log (1 / x) = - Real.log x := by
  sorry

lemma Real.log_le_log_of_le_one {x y : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hy1 : y ≤ 1) (hxy : x ≤ y) :
    Real.log y ≤ Real.log x := by
  sorry

lemma Real.log_pos_of_gt_one {x : ℝ} (hx : x > 1) :
    Real.log x > 0 := by
  sorry

lemma Real.log_neg_of_between_zero_one {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Real.log x < 0 := by
  sorry

lemma Real.log_eq_zero_iff_eq_one_or_zero_or_neg_one (x : ℝ) :
    Real.log x = 0 ↔ x = 0 ∨ x = 1 ∨ x = -1 := by
  sorry
