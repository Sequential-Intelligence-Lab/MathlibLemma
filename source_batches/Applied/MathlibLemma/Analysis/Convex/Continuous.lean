import Mathlib

variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/

lemma ConvexOn.comp_affineMap
    (hf : ConvexOn ℝ C f) (φ : E →ᵃ[ℝ] F) :
    ConvexOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConcaveOn.comp_affineMap
    (hf : ConcaveOn ℝ C f) (φ : E →ᵃ[ℝ] F) :
    ConcaveOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConvexOn.comp_linearMap
    (hf : ConvexOn ℝ C f) (L : E →ₗ[ℝ] F) :
    ConvexOn ℝ (L ⁻¹' C) (fun x => f (L x)) := by
  sorry

lemma ConcaveOn.comp_linearMap
    (hf : ConcaveOn ℝ C f) (L : E →ₗ[ℝ] F) :
    ConcaveOn ℝ (L ⁻¹' C) (fun x => f (L x)) := by
  sorry

lemma ConvexOn.comp_isometry
    (hf : ConvexOn ℝ C f) {φ : E ≃ᵢ F} :
    ConvexOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConcaveOn.comp_isometry
    (hf : ConcaveOn ℝ C f) {φ : E ≃ᵢ F} :
    ConcaveOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConvexOn.comp_isometryOn
    (hf : ConvexOn ℝ C f) {φ : E → F} (hφ : Isometry φ) :
    ConvexOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConcaveOn.comp_isometryOn
    (hf : ConcaveOn ℝ C f) {φ : E → F} (hφ : Isometry φ) :
    ConcaveOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry

lemma ConvexOn.comp_affineMap_image
    (hf : ConvexOn ℝ C f) (φ : E →ᵃ[ℝ] F) :
    ConvexOn ℝ (φ '' C) (fun y => ⨅ x : {x // x ∈ C}, if h : φ x = y then f x else 0) := by
  sorry

lemma ConvexOn.indicator
    (hf : ConvexOn ℝ C f) (hC : Convex ℝ C) :
    ConvexOn ℝ C (Set.indicator C f) := by
  sorry

lemma ConcaveOn.indicator
    (hf : ConcaveOn ℝ C f) (hC : Convex ℝ C) :
    ConcaveOn ℝ C (Set.indicator C f) := by
  sorry

lemma ConvexOn.monotoneOn_of_sublevelSets_convex
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hSub : ∀ r, Convex ℝ {x ∈ C | f x ≤ r}) :
    MonotoneOn f C := by
  sorry

lemma ConcaveOn.antitoneOn_of_superlevelSets_convex
    (hf : ConcaveOn ℝ C f)
    (hC : Convex ℝ C)
    (hSup : ∀ r, Convex ℝ {x ∈ C | r ≤ f x}) :
    AntitoneOn f C := by
  sorry

lemma ConvexOn.slope_mono_twoPoints
    (hf : ConvexOn ℝ C f) {x y z : E}
    (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ C)
    (hxy : x ≠ y) (hyz : y ≠ z)
    (hlen : ‖x - y‖ ≤ ‖y - z‖) :
    (f y - f x) / ‖y - x‖ ≤ (f z - f y) / ‖z - y‖ := by
  sorry

lemma ConvexOn.secant_slope_le_subderiv
    (hf : ConvexOn ℝ C f) {x y : E} (hx : x ∈ C) (hy : y ∈ C)
    (g : E →L[ℝ] ℝ)
    (hg : ∀ z ∈ C, f z ≥ f x + g (z - x)) :
    (f y - f x) ≤ g (y - x) := by
  sorry

lemma ConcaveOn.secant_slope_ge_superderiv
    (hf : ConcaveOn ℝ C f) {x y : E} (hx : x ∈ C) (hy : y ∈ C)
    (g : E →L[ℝ] ℝ)
    (hg : ∀ z ∈ C, f z ≤ f x + g (z - x)) :
    (f y - f x) ≥ g (y - x) := by
  sorry

lemma ConvexOn.add_const (hf : ConvexOn ℝ C f) (c : ℝ) :
    ConvexOn ℝ C fun x => f x + c := by
  sorry

lemma ConcaveOn.add_const (hf : ConcaveOn ℝ C f) (c : ℝ) :
    ConcaveOn ℝ C fun x => f x + c := by
  sorry

lemma ConvexOn.const_add (hf : ConvexOn ℝ C f) (c : ℝ) :
    ConvexOn ℝ C fun x => c + f x := by
  sorry

lemma ConcaveOn.const_add (hf : ConcaveOn ℝ C f) (c : ℝ) :
    ConcaveOn ℝ C fun x => c + f x := by
  sorry

lemma ConvexOn.sub_const (hf : ConvexOn ℝ C f) (c : ℝ) :
    ConvexOn ℝ C fun x => f x - c := by
  sorry

lemma ConcaveOn.sub_const (hf : ConcaveOn ℝ C f) (c : ℝ) :
    ConcaveOn ℝ C fun x => f x - c := by
  sorry

lemma ConvexOn.const_sub (hf : ConcaveOn ℝ C f) (c : ℝ) :
    ConvexOn ℝ C fun x => c - f x := by
  sorry

lemma ConcaveOn.const_sub (hf : ConvexOn ℝ C f) (c : ℝ) :
    ConcaveOn ℝ C fun x => c - f x := by
  sorry

lemma ConvexOn.mul_nonneg (hf : ConvexOn ℝ C f) (hg : ConvexOn ℝ C g)
    (hnonneg : ∀ x ∈ C, 0 ≤ g x) :
    ConvexOn ℝ C fun x => f x * g x := by
  sorry

lemma ConcaveOn.mul_nonpos (hf : ConcaveOn ℝ C f) (hg : ConvexOn ℝ C g)
    (hnonpos : ∀ x ∈ C, g x ≤ 0) :
    ConcaveOn ℝ C fun x => f x * g x := by
  sorry

lemma ConvexOn.comp_mono (hf : ConvexOn ℝ C f) {φ : ℝ → ℝ}
    (hφ : ConvexOn ℝ (f '' C) φ) (hmono : Monotone φ) :
    ConvexOn ℝ C (fun x => φ (f x)) := by
  sorry

lemma ConcaveOn.comp_antitone (hf : ConvexOn ℝ C f) {φ : ℝ → ℝ}
    (hφ : ConcaveOn ℝ (f '' C) φ) (hanti : Antitone φ) :
    ConvexOn ℝ C (fun x => φ (f x)) := by
  sorry

lemma ConvexOn.comp_strictMono (hf : ConvexOn ℝ C f) {φ : ℝ → ℝ}
    (hφ : ConvexOn ℝ (f '' C) φ) (hmono : StrictMono φ) :
    ConvexOn ℝ C (fun x => φ (f x)) := by
  sorry

lemma ConvexOn.comp_strictAnti (hf : ConcaveOn ℝ C f) {φ : ℝ → ℝ}
    (hφ : ConcaveOn ℝ (f '' C) φ) (hmono : StrictAnti φ) :
    ConcaveOn ℝ C (fun x => φ (f x)) := by
  sorry

lemma ConvexOn.max (hf : ConvexOn ℝ C f) (hg : ConvexOn ℝ C g) :
    ConvexOn ℝ C fun x => max (f x) (g x) := by
  sorry

lemma ConcaveOn.min (hf : ConcaveOn ℝ C f) (hg : ConcaveOn ℝ C g) :
    ConcaveOn ℝ C fun x => min (f x) (g x) := by
  sorry

lemma ConvexOn.smul (hf : ConvexOn ℝ C f) {a : ℝ} (ha : 0 ≤ a) :
    ConvexOn ℝ C fun x => a * f x := by
  sorry

lemma ConcaveOn.smul (hf : ConcaveOn ℝ C f) {a : ℝ} (ha : 0 ≤ a) :
    ConcaveOn ℝ C fun x => a * f x := by
  sorry

lemma ConvexOn.inv (hf : ConcaveOn ℝ C f) (hpos : ∀ x ∈ C, 0 < f x) :
    ConvexOn ℝ C fun x => (f x)⁻¹ := by
  sorry

lemma ConcaveOn.inv (hf : ConvexOn ℝ C f) (hpos : ∀ x ∈ C, 0 < f x) :
    ConcaveOn ℝ C fun x => (f x)⁻¹ := by
  sorry

lemma ConvexOn.log (hf : ConcaveOn ℝ C f) (hpos : ∀ x ∈ C, 0 < f x) :
    ConcaveOn ℝ C fun x => Real.log (f x) := by
  sorry

lemma ConcaveOn.exp (hf : ConvexOn ℝ C f) :
    ConvexOn ℝ C fun x => Real.exp (f x) := by
  sorry

lemma ConvexOn.pow_two (hf : ConvexOn ℝ C f) :
    ConvexOn ℝ C fun x => (f x) ^ 2 := by
  sorry

lemma ConcaveOn.sqrt (hf : ConcaveOn ℝ C f) (hpos : ∀ x ∈ C, 0 ≤ f x) :
    ConcaveOn ℝ C fun x => Real.sqrt (f x) := by
  sorry

/-! ### Lipschitz / Hölder refinements -/

lemma ConvexOn.locallyHolderOn
    (hC : IsOpen C) (hf : ConvexOn ℝ C f) {α : ℝ} (hα : (0 : ℝ) < α ∧ α ≤ 1) :
    ∀ x ∈ C, ∃ K : ℝ≥0, ∀ᶠ y in 𝓝 x, ‖f y - f x‖ ≤ K * ‖y - x‖^α := by
  sorry

lemma ConcaveOn.locallyHolderOn
    (hC : IsOpen C) (hf : ConcaveOn ℝ C f) {α : ℝ} (hα : (0 : ℝ) < α ∧ α ≤ 1) :
    ∀ x ∈ C, ∃ K : ℝ≥0, ∀ᶠ y in 𝓝 x, ‖f y - f x‖ ≤ K * ‖y - x‖^α := by
  sorry

lemma ConvexOn.lipschitzOnWith_ball_center
    (hf : ConvexOn ℝ (Metric.ball x₀ r) f)
    (hbound : ∀ x ∈ Metric.ball x₀ r, |f x| ≤ M) :
    ∃ K, LipschitzOnWith K f (Metric.ball x₀ (r / 2)) := by
  sorry

lemma ConvexOn.global_lipschitz_of_quadratic_bound
    (hf : ConvexOn ℝ univ f)
    (hbound : ∀ x, ‖f x‖ ≤ M * (1 + ‖x‖^2)) :
    ∀ R > 0, ∃ K, LipschitzOnWith K f (Metric.ball 0 R) := by
  sorry

/-! ### Interaction with derivatives / subdifferentials -/

lemma ConvexOn.hasFDerivAt_subgradient
    [CompleteSpace E]
    (hf : ConvexOn ℝ C f) (hx : x ∈ interior C)
    (g : E →L[ℝ] ℝ)
    (hg : ∀ y ∈ C, f y ≥ f x + g (y - x))
    (hlim : Tendsto (fun h : ℝ × E => (f (x + h.1 • h.2) - f x) / h.1)
              (𝓝 (0, 0)) (𝓝 (g 0))) :
    HasFDerivAt f g x := by
  sorry

lemma ConvexOn.hasDerivAt_real_subgradient
    (hf : ConvexOn ℝ (Set.univ : Set ℝ) f) (x : ℝ)
    (g : ℝ)
    (hg : ∀ y, f y ≥ f x + g * (y - x))
    (hg' : ∀ y, f y ≥ f x + g * (x - y)) :
    HasDerivAt f g x := by
  sorry

lemma ConvexOn.gradient_monotone
    {f : E → ℝ} (hf : ConvexOn ℝ univ f)
    {∇f : E → E}
    (hderiv : ∀ x, HasGradientAt f (∇f x) x) :
    Monotone fun x : E × E => inner (∇f x.1 - ∇f x.2) (x.1 - x.2) := by
  sorry

/-! ### Convexity / concavity of norm-like functions -/

lemma convexOn_norm_sq : ConvexOn ℝ (Set.univ : Set E) (fun x : E => ‖x‖^2) := by
  sorry

lemma convexOn_dist_sq_left (y : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun x : E => ‖x - y‖^2) := by
  sorry

lemma convexOn_dist_sq_right (x : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun y : E => ‖x - y‖^2) := by
  sorry

lemma convexOn_norm_add_const (c : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun x => ‖x + c‖) := by
  sorry

lemma convexOn_norm_sub_const (c : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun x => ‖x - c‖) := by
  sorry

lemma convexOn_dist_left (c : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun x => dist x c) := by
  sorry

lemma convexOn_dist_right (c : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun x => dist c x) := by
  sorry

/-! ### Interaction with measure/integration -/

variable [MeasurableSpace E] [OpensMeasurableSpace E]
variable {μ : MeasureTheory.Measure E}

lemma ConvexOn.integrableOn_of_locallyBounded
    (hf : ConvexOn ℝ C f)
    (hC : MeasurableSet C)
    (hμ : μ C < ∞)
    (hlocal : ∀ x ∈ C, ∃ r > 0, ∃ M, ∀ y ∈ C ∩ Metric.ball x r, ‖f y‖ ≤ M) :
    MeasureTheory.IntegrableOn f C μ := by
  sorry

lemma ConvexOn.aestronglyMeasurable
    (hf : ConvexOn ℝ C f)
    (hC : MeasurableSet C)
    (hfcont : ContinuousOn f C) :
    MeasureTheory.AEStronglyMeasurable (fun x => f x) (μ.restrict C) := by
  sorry

lemma ConvexOn.integral_le_midpoint
    [FiniteDimensional ℝ E]
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hμ : μ C = 1)
    (hx : x ∈ C) :
    ∫ y in C, f y ∂μ ≤ f x := by
  sorry

/-! ### Intrinsic interior variants (once intrinsicInterior is available) -/

lemma ConvexOn.continuousOn_intrinsicInterior'
    (hf : ConvexOn ℝ C f) :
    ContinuousOn f (Convex.intrinsicInterior ℝ C) := by
  sorry

lemma ConcaveOn.continuousOn_intrinsicInterior'
    (hf : ConcaveOn ℝ C f) :
    ContinuousOn f (Convex.intrinsicInterior ℝ C) := by
  sorry

lemma ConvexOn.locallyLipschitzOn_intrinsicInterior'
    (hf : ConvexOn ℝ C f) :
    LocallyLipschitzOn (Convex.intrinsicInterior ℝ C) f := by
  sorry

lemma ConcaveOn.locallyLipschitzOn_intrinsicInterior'
    (hf : ConcaveOn ℝ C f) :
    LocallyLipschitzOn (Convex.intrinsicInterior ℝ C) f := by
  sorry

/-! ### Sublevel / superlevel sets -/

lemma ConvexOn.sublevelSet_convex
    (hf : ConvexOn ℝ C f) (hC : Convex ℝ C) (r : ℝ) :
    Convex ℝ {x ∈ C | f x ≤ r} := by
  sorry

lemma ConcaveOn.superlevelSet_convex
    (hf : ConcaveOn ℝ C f) (hC : Convex ℝ C) (r : ℝ) :
    Convex ℝ {x ∈ C | r ≤ f x} := by
  sorry

lemma ConvexOn.lowerSemicontinuous_nhds
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hx : x ∈ interior C) :
    Filter.IsLowerSemicontinuousAt f x := by
  sorry

lemma ConcaveOn.upperSemicontinuous_nhds
    (hf : ConcaveOn ℝ C f)
    (hC : Convex ℝ C)
    (hx : x ∈ interior C) :
    Filter.IsUpperSemicontinuousAt f x := by
  sorry

/-! ### Interaction with extrema and compactness -/

lemma ConvexOn.exists_minOn_closedBall
    (hf : ConvexOn ℝ (Metric.closedBall x₀ r) f)
    (hcont : ContinuousOn f (Metric.closedBall x₀ r))
    (hr : 0 < r) :
    ∃ x ∈ Metric.closedBall x₀ r, ∀ y ∈ Metric.closedBall x₀ r, f x ≤ f y := by
  sorry

lemma ConvexOn.exists_maxOn_closedBall
    (hf : ConcaveOn ℝ (Metric.closedBall x₀ r) f)
    (hcont : ContinuousOn f (Metric.closedBall x₀ r))
    (hr : 0 < r) :
    ∃ x ∈ Metric.closedBall x₀ r, ∀ y ∈ Metric.closedBall x₀ r, f y ≤ f x := by
  sorry

lemma ConvexOn.eq_const_of_hasMin_and_hasMax
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    {a b : E} (ha : a ∈ C) (hb : b ∈ C)
    (hmin : ∀ x ∈ C, f a ≤ f x)
    (hmax : ∀ x ∈ C, f x ≤ f b) :
    ∀ x ∈ C, f x = f a := by
  sorry

lemma ConvexOn.isConst_of_bddBelow_bddAbove
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hbb : ∀ x ∈ C, ∃ m, m ≤ f x)
    (hba : ∀ x ∈ C, ∃ M, f x ≤ M) :
    ∀ x y ∈ C, f x = f y := by
  sorry

/-! ### Finite-dimensionality and affine hull -/

lemma ConvexOn.restrict_affineSpan
    (hf : ConvexOn ℝ C f) :
    ConvexOn ℝ (AffineSubspace.affineSpan ℝ C : Set E) f := by
  sorry

lemma ConvexOn.eq_on_affineSpan
    (hf : ConvexOn ℝ C f) (hg : ConvexOn ℝ C g)
    (h : Set.EqOn f g C) :
    Set.EqOn f g (AffineSubspace.affineSpan ℝ C : Set E) := by
  sorry

lemma ConvexOn.comp_embedding
    (hf : ConvexOn ℝ C f)
    (e : E ↪ F) (he : ∀ x y, ‖e x - e y‖ = ‖x - y‖) :
    ConvexOn ℝ (e '' C) (fun y => f (Classical.choose (by classical exact
      ⟨(Classical.choice (Classical.decEq _) : E), by sorry⟩))) := by
  sorry

/-! ### Miscellaneous geometric inequalities -/

lemma ConvexOn.middle_le (hf : ConvexOn ℝ C f)
    {x y} (hx : x ∈ C) (hy : y ∈ C) :
    f ((x + y) / 2) ≤ (f x + f y) / 2 := by
  sorry

lemma ConcaveOn.le_middle (hf : ConcaveOn ℝ C f)
    {x y} (hx : x ∈ C) (hy : y ∈ C) :
    (f x + f y) / 2 ≤ f ((x + y) / 2) := by
  sorry

lemma ConvexOn.between_values
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    {x y} (hx : x ∈ C) (hy : y ∈ C) {t : ℝ} (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    f (t • x + (1 - t) • y) ≤ max (f x) (f y) := by
  sorry

lemma ConcaveOn.between_values
    (hf : ConcaveOn ℝ C f)
    (hC : Convex ℝ C)
    {x y} (hx : x ∈ C) (hy : y ∈ C) {t : ℝ} (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    min (f x) (f y) ≤ f (t • x + (1 - t) • y) := by
  sorry

lemma ConvexOn.bound_of_mem_segment
    (hf : ConvexOn ℝ C f)
    {x y z} (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ [x -[ℝ] y]) :
    f z ≤ max (f x) (f y) := by
  sorry

lemma ConcaveOn.bound_of_mem_segment
    (hf : ConcaveOn ℝ C f)
    {x y z} (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ [x -[ℝ] y]) :
    min (f x) (f y) ≤ f z := by
  sorry

/-! ### Approximation by affine functions -/

lemma ConvexOn.exists_affine_le
    (hf : ConvexOn ℝ C f)
    (x₀ ∈ C) :
    ∃ (g : E →ᵃ[ℝ] ℝ), (∀ x ∈ C, g x ≤ f x) ∧ g x₀ = f x₀ := by
  sorry

lemma ConcaveOn.exists_affine_ge
    (hf : ConcaveOn ℝ C f)
    (x₀ ∈ C) :
    ∃ (g : E →ᵃ[ℝ] ℝ), (∀ x ∈ C, f x ≤ g x) ∧ g x₀ = f x₀ := by
  sorry

/-! ### Interaction with closure -/

lemma ConvexOn.closure
    (hf : ConvexOn ℝ C f)
    (hcont : ContinuousOn f (closure C)) :
    ConvexOn ℝ (closure C) f := by
  sorry

lemma ConcaveOn.closure
    (hf : ConcaveOn ℝ C f)
    (hcont : ContinuousOn f (closure C)) :
    ConcaveOn ℝ (closure C) f := by
  sorry

lemma ConvexOn.closure_eq_closure_graph
    (hf : ConvexOn ℝ C f)
    (hcont : ContinuousOn f C) :
    closure {p : E × ℝ | p.1 ∈ C ∧ p.2 = f p.1} =
      {p : E × ℝ | p.1 ∈ closure C ∧ p.2 = f p.1} := by
  sorry

/-! ### Convexity on lines / segments -/

lemma ConvexOn.restrict_line
    (hf : ConvexOn ℝ C f) (x y : E)
    (hseg : segment ℝ x y ⊆ C) :
    ConvexOn ℝ (segment ℝ x y) f := by
  sorry

lemma ConcaveOn.restrict_line
    (hf : ConcaveOn ℝ C f) (x y : E)
    (hseg : segment ℝ x y ⊆ C) :
    ConcaveOn ℝ (segment ℝ x y) f := by
  sorry

lemma ConvexOn.oneDim_to_real
    (hf : ConvexOn ℝ (Set.univ : Set ℝ) f) (x y : ℝ) (t : ℝ) :
    f (t * x + (1 - t) * y) ≤ t * f x + (1 - t) * f y := by
  sorry

lemma ConcaveOn.oneDim_to_real
    (hf : ConcaveOn ℝ (Set.univ : Set ℝ) f) (x y : ℝ) (t : ℝ) :
    t * f x + (1 - t) * f y ≤ f (t * x + (1 - t) * y) := by
  sorry

/-! ### Strong convexity variants -/

def StrongConvexOn (K : ℝ) (C : Set E) (f : E → ℝ) : Prop :=
  ∀ ⦃x y⦄, x ∈ C → y ∈ C →
    ∀ t ∈ Icc (0 : ℝ) 1,
      f (t • x + (1 - t) • y) ≤
        t * f x + (1 - t) * f y - (K / 2) * t * (1 - t) * ‖x - y‖^2

lemma StrongConvexOn.convexOn {K : ℝ} (hK : 0 ≤ K) (hf : StrongConvexOn K C f) :
    ConvexOn ℝ C f := by
  sorry

lemma StrongConvexOn.unique_min
    {K : ℝ} (hK : 0 < K) (hf : StrongConvexOn K C f)
    (hC : Convex ℝ C)
    {x₁ x₂ : E} (hx₁ : x₁ ∈ C) (hx₂ : x₂ ∈ C)
    (hmin₁ : ∀ x ∈ C, f x₁ ≤ f x)
    (hmin₂ : ∀ x ∈ C, f x₂ ≤ f x) :
    x₁ = x₂ := by
  sorry

lemma StrongConvexOn.coercive
    {K : ℝ} (hK : 0 < K) (hf : StrongConvexOn K (Set.univ : Set E) f) :
    ∀ M : ℝ, ∃ R, ∀ x, R ≤ ‖x‖ → M ≤ f x := by
  sorry

/-! ### Miscellaneous -/

lemma ConvexOn.isBoundedUnder_on_compact
    (hf : ConvexOn ℝ C f)
    (hC : IsCompact C) :
    (Filter.cocompact E).IsBoundedUnder (· ≤ ·) (fun x => if x ∈ C then f x else 0) := by
  sorry

lemma ConcaveOn.isBoundedUnder_on_compact
    (hf : ConcaveOn ℝ C f)
    (hC : IsCompact C) :
    (Filter.cocompact E).IsBoundedUnder (· ≥ ·) (fun x => if x ∈ C then f x else 0) := by
  sorry

lemma ConvexOn.image_segment_subset
    (hf : ConvexOn ℝ C f)
    (hx : x ∈ C) (hy : y ∈ C) :
    Set.seg ℝ (f x) (f y) ⊆ f '' (Set.seg ℝ x y) := by
  sorry

lemma ConcaveOn.image_segment_subset
    (hf : ConcaveOn ℝ C f)
    (hx : x ∈ C) (hy : y ∈ C) :
    Set.seg ℝ (f y) (f x) ⊆ f '' (Set.seg ℝ x y) := by
  sorry