import Mathlib

lemma sqrt_eq_iff_sq_eq {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x = √y ↔ x = y := by
  sorry

lemma sqrt_le_iff_sq_le {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x ≤ √y ↔ x ≤ y := by
  sorry

lemma sqrt_lt_iff_sq_lt {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x < √y ↔ x < y := by
  sorry

lemma sqrt_injective_on_Ici : Set.InjOn Real.sqrt (Set.Ici (0 : ℝ)) := by
  sorry

lemma sqrt_strictMono_on_Ici : StrictMonoOn Real.sqrt (Set.Ici (0 : ℝ)) := by
  sorry

lemma sqrt_mono_on_Ici : MonotoneOn Real.sqrt (Set.Ici (0 : ℝ)) := by
  sorry

lemma sqrt_lipschitz_on_with_Icc (a b : ℝ) (h : 0 < a) :
    LipschitzOnWith (Real.sqrtLipConst a b) Real.sqrt (Set.Icc a b) := by
  sorry

lemma sqrt_uniformContinuousOn_Icc (a b : ℝ) (h : 0 ≤ a) :
    UniformContinuousOn Real.sqrt (Set.Icc a b) := by
  sorry

lemma sqrt_uniformContinuousOn_Ici :
    UniformContinuousOn Real.sqrt (Set.Ici 0) := by
  sorry

lemma sqrt_comp_self (x : ℝ) :
    √(x ^ 2) = |x| := by
  sorry

lemma sqrt_pow_two (x : ℝ) :
    √(x ^ 2) = |x| := by
  sorry

lemma sqrt_mul_self_abs (x : ℝ) :
    √x * √x = |x| := by
  sorry

lemma sqrt_mul_self_nonneg (hx : 0 ≤ x) :
    √x * √x = x := by
  sorry

lemma sqrt_ne_zero' {x : ℝ} (hx : 0 < x) :
    √x ≠ 0 := by
  sorry

lemma sqrt_eq_iff_sq_eq_abs {x y : ℝ} (hx : 0 ≤ x) :
    √x = |y| ↔ x = y ^ 2 := by
  sorry

lemma sqrt_sq_eq_abs (x : ℝ) :
    √(x ^ 2) = |x| := by
  sorry

lemma sqrt_sq_eq_self_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    √(x ^ 2) = x := by
  sorry

lemma sqrt_inv (x : ℝ) (hx : 0 ≤ x) :
    √(x⁻¹) = (√x)⁻¹ := by
  sorry

lemma sqrt_div_self (x : ℝ) (hx : 0 < x) :
    √x / √x = 1 := by
  sorry

lemma sqrt_mul_self_cancel (x : ℝ) (hx : 0 ≤ x) :
    √x * √x = x := by
  sorry

lemma sqrt_mul_left (x y : ℝ) (hx : 0 ≤ x) :
    √(x * y) = √x * √y := by
  sorry

lemma sqrt_mul_right (x y : ℝ) (hy : 0 ≤ y) :
    √(x * y) = √x * √y := by
  sorry

lemma sqrt_pow (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    √(x ^ (2 * n)) = x ^ n := by
  sorry

lemma sqrt_pow' (x : ℝ) (n : ℕ) :
    √(x ^ (2 * n)) = |x| ^ n := by
  sorry

lemma sqrt_inv_sq (x : ℝ) :
    √(x⁻¹ ^ 2) = |x|⁻¹ := by
  sorry

lemma sqrt_le_sqrt_iff {x y : ℝ} :
    √x ≤ √y ↔ 0 ≤ x ∧ x ≤ y := by
  sorry

lemma sqrt_lt_sqrt_iff {x y : ℝ} :
    √x < √y ↔ 0 ≤ x ∧ x < y := by
  sorry

lemma sqrt_eq_zero_iff' {x : ℝ} :
    √x = 0 ↔ x ≤ 0 := by
  sorry

lemma sqrt_pos_iff' {x : ℝ} :
    0 < √x ↔ 0 < x := by
  sorry

lemma sqrt_nonneg' (x : ℝ) :
    0 ≤ √x := by
  sorry

lemma sqrt_le_one_iff {x : ℝ} :
    √x ≤ 1 ↔ 0 ≤ x ∧ x ≤ 1 := by
  sorry

lemma one_le_sqrt_iff {x : ℝ} :
    1 ≤ √x ↔ 1 ≤ x := by
  sorry

lemma sqrt_le_sqrt_of_le' {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x ≤ y) :
    √x ≤ √y := by
  sorry

lemma sqrt_strictMonoOn_Ioi :
    StrictMonoOn Real.sqrt (Set.Ioi 0) := by
  sorry

lemma sqrt_closedEmbedding_Ici :
    ClosedEmbedding (fun x : {x : ℝ // 0 ≤ x} => √(x : ℝ)) := by
  sorry

lemma sqrt_induction_ineq {a b : ℝ} (h0 : 0 ≤ a) (h1 : 0 ≤ b) :
    √(a + b) ≤ √a + √b := by
  sorry

lemma sqrt_add_le (a b : ℝ) :
    √(a + b) ≤ √(a) + √(b) := by
  sorry

lemma sqrt_real_mul_self (x : ℝ) :
    Real.sqrt (x * x) = |x| := by
  sorry

lemma sqrt_real_mul_self_nonneg {x : ℝ} (hx : 0 ≤ x) :
    Real.sqrt (x * x) = x := by
  sorry

lemma sqrt_eq_iff_sq_eq_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt x = Real.sqrt y ↔ x = y := by
  sorry

lemma continuous_sqrt :
    Continuous Real.sqrt := by
  sorry

lemma differentiableAt_sqrt' {x : ℝ} (hx : x ≠ 0) :
    DifferentiableAt ℝ Real.sqrt x := by
  sorry

lemma differentiableOn_sqrt_compl_zero :
    DifferentiableOn ℝ Real.sqrt {x : ℝ | x ≠ 0} := by
  sorry

lemma contDiff_sqrt_compl_zero :
    ContDiff ℝ ⊤ fun x : {x : ℝ // x ≠ 0} => Real.sqrt x := by
  sorry

lemma deriv_sqrt' (x : ℝ) (hx : x ≠ 0) :
    deriv Real.sqrt x = 1 / (2 * √x) := by
  sorry

lemma deriv_sqrt_at_pos {x : ℝ} (hx : 0 < x) :
    deriv Real.sqrt x = 1 / (2 * √x) := by
  sorry

lemma deriv_sqrt_at_neg {x : ℝ} (hx : x < 0) :
    deriv Real.sqrt x = 0 := by
  sorry

lemma sqrt_comp (f : ℝ → ℝ) :
    Real.sqrt ∘ f = fun x => √(f x) := by
  sorry

lemma measurable_sqrt :
    Measurable Real.sqrt := by
  sorry

lemma aeStronglyMeasurable_sqrt {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.AEStronglyMeasurable (fun x => √(f x)) μ := by
  sorry

lemma integrable_sqrt_of_nonneg {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ f x) :
    MeasureTheory.Integrable (fun x => √(f x)) μ := by
  sorry

lemma sqrt_mem_closure_image_Ici (x : ℝ) :
    √x ∈ closure (Real.sqrt '' Set.Ici 0) := by
  sorry

lemma sqrt_mem_Icc (x : ℝ) (hx : 0 ≤ x) :
    √x ∈ Set.Icc 0 (max 1 x) := by
  sorry

lemma tendsto_sqrt_atTop :
    Filter.Tendsto Real.sqrt Filter.atTop Filter.atTop := by
  sorry

lemma tendsto_sqrt_atTop_nhds_0_inv :
    Filter.Tendsto (fun x : ℝ => √x) Filter.atTop (𝓝 (0 : ℝ)) :=
  by
  sorry

lemma sqrt_sq_le (x : ℝ) :
    (√(x ^ 2)) ≤ |x| := by
  sorry

lemma sqrt_sq_ge (x : ℝ) :
    |x| ≤ √(x ^ 2) := by
  sorry

lemma sqrt_mul_sq (x y : ℝ) :
    √(x ^ 2 * y) = |x| * √y := by
  sorry

lemma sqrt_sq_mul (x y : ℝ) :
    √(x * y ^ 2) = √x * |y| := by
  sorry

lemma sqrt_le_sqrt_mul_self (x : ℝ) :
    √x ≤ √(x * x) := by
  sorry

lemma sqrt_comp_mul (f g : ℝ → ℝ) :
    (fun x => √(f x * g x)) = fun x => √(f x) * √(g x) := by
  sorry

lemma hasDerivAt_sqrt_real {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  sorry

lemma sqrt_image_Ici :
    Real.sqrt '' Set.Ici (0 : ℝ) = Set.Ici 0 := by
  sorry

lemma sqrt_image_Ioi :
    Real.sqrt '' Set.Ioi (0 : ℝ) = Set.Ioi 0 := by
  sorry

lemma isClosed_range_sqrt :
    IsClosed (Set.range Real.sqrt) := by
  sorry

lemma range_sqrt :
    Set.range Real.sqrt = Set.Ici (0 : ℝ) := by
  sorry

lemma sqrt_surjective_Ici :
    Function.Surjective (fun x : {x : ℝ // 0 ≤ x} => √(x : ℝ)) := by
  sorry

lemma sqrt_preimage_Ici (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ici 0) = {x | 0 ≤ x ∧ √x ∈ s} := by
  sorry

lemma sqrt_preimage_Ioi (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
  sorry

lemma sqrt_continuousAt {x : ℝ} :
    ContinuousAt Real.sqrt x := by
  sorry

lemma sqrt_hasDerivWithinAt_Ioi {x : ℝ} (hx : 0 < x) :
    HasDerivWithinAt Real.sqrt (1 / (2 * √x)) (Set.Ioi 0) x := by
  sorry

lemma sqrt_hasDerivWithinAt_Ici {x : ℝ} (hx : 0 < x) :
    HasDerivWithinAt Real.sqrt (1 / (2 * √x)) (Set.Ici 0) x := by
  sorry

lemma sqrt_isometryOn_Ici :
    IsometryOn Real.sqrt (Set.Ici 0) :=
  by
  sorry

lemma sqrt_strictConvexOn_Ici :
    StrictConvexOn ℝ (Set.Ici 0) Real.sqrt := by
  sorry

lemma sqrt_convexOn_Ici :
    ConvexOn ℝ (Set.Ici 0) Real.sqrt := by
  sorry

lemma sqrt_le_add (x y : ℝ) :
    √x ≤ √(x + y) + √y := by
  sorry

lemma sqrt_add_mul_self (x : ℝ) :
    √(x + x ^ 2) = √x * √(1 + x) := by
  sorry

lemma sqrt_comp_pow_two :
    Real.sqrt ∘ (fun x : ℝ => x ^ 2) = fun x => |x| := by
  sorry

lemma sqrt_comp_mul_self (f : ℝ → ℝ) :
    Real.sqrt ∘ (fun x => f x * f x) = fun x => |f x| := by
  sorry

lemma sqrt_comp_sq (f : ℝ → ℝ) :
    (fun x => √(f x ^ 2)) = fun x => |f x| := by
  sorry

lemma sq_comp_sqrt (f : ℝ → ℝ) :
    (fun x => (√(f x)) ^ 2) = fun x => max 0 (f x) := by
  sorry

lemma sqrt_sub_sq (x y : ℝ) (hxy : y ≤ x) :
    √(x - y) ^ 2 = x - y := by
  sorry

lemma sqrt_add_sq (x y : ℝ) (hx : 0 ≤ x) :
    √(x + y ^ 2) ^ 2 = x + y ^ 2 := by
  sorry

lemma sqrt_periodic_comp {f : ℝ → ℝ} (hf : Function.Periodic f T) :
    Function.Periodic (fun x => √(f x)) T := by
  sorry

lemma sqrt_even_comp {f : ℝ → ℝ} (hf : Function.Even f) :
    Function.Even (fun x => √(f x)) := by
  sorry

lemma sqrt_odd_comp_sq {f : ℝ → ℝ} (hf : Function.Odd f) :
    Function.Even (fun x => √(f x ^ 2)) := by
  sorry

lemma contDiff_sqrt_at {n : WithTop ℕ∞} {x : ℝ} (hx : x ≠ 0) :
    ContDiffAt ℝ n Real.sqrt x := by
  sorry

lemma contDiffOn_sqrt_compl {n : WithTop ℕ∞} :
    ContDiffOn ℝ n Real.sqrt {x : ℝ | x ≠ 0} := by
  sorry

lemma contDiff_sqrt_sub {n : WithTop ℕ∞} :
    ContDiff ℝ n (fun p : ℝ × ℝ => √(p.1 - p.2)) := by
  sorry

lemma sqrt_integrable_comp {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hpos : ∀ᵐ x ∂μ, 0 ≤ f x) :
    MeasureTheory.Integrable (fun x => √(f x)) μ := by
  sorry

lemma sqrt_snorm_le {α E} [MeasureTheory.MeasurableSpace α]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {μ : MeasureTheory.Measure α} {p : ℝ≥0∞} {f : α → ℝ}
    (hp : 0 < p) :
    ∥fun x => √(f x)∥_[p, μ] ≤ ∥f∥_[p, μ] := by
  sorry

lemma sqrt_sup_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(max x y) = max (√x) (√y) := by
  sorry

lemma sqrt_inf_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(min x y) = min (√x) (√y) := by
  sorry

lemma sqrt_map_inf {α} {f g : α → ℝ} :
    (fun x => √(min (f x) (g x))) = fun x => min (√(f x)) (√(g x)) := by
  sorry

lemma sqrt_map_sup {α} {f g : α → ℝ} :
    (fun x => √(max (f x) (g x))) = fun x => max (√(f x)) (√(g x)) := by
  sorry

lemma sqrt_smul (a x : ℝ) (ha : 0 ≤ a) :
    √(a * x) = √a * √x := by
  sorry

lemma sqrt_monotone :
    Monotone Real.sqrt := by
  sorry

lemma sqrt_strictMono :
    StrictMono Real.sqrt := by
  sorry

lemma sqrt_comp_abs :
    (fun x : ℝ => √|x|) = fun x => √(x ^ 2) := by
  sorry

lemma sqrt_abs (x : ℝ) :
    √|x| = √(x ^ 2) := by
  sorry
