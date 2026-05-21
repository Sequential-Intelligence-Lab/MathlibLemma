import Mathlib

variable
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
  {H : Type*} [TopologicalSpace H]
  {M : Type*} [TopologicalSpace M]
  {I : ModelWithCorners ℝ E H}
  {J : ModelWithCorners ℝ F H}
  {x y z : M}

/-! ### Riemannian distance and basic properties -/

lemma riemannianEDist_le_of_subpath
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b c d : ℝ} (hγ : ContMDiffOn I I 1 γ (Icc (min a b) (max c d)))
    (hmono : a ≤ b → c ≤ d) (habc : a ≤ c) (hbd : d ≤ b) :
    riemannianEDist I (γ c) (γ d) ≤ riemannianEDist I (γ a) (γ b) := by
  sorry

lemma riemannianEDist_eq_zero_of_locally_const
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I 1 E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ} (hγ : ∀ t ∈ Icc a b, γ t = γ a) :
    riemannianEDist I (γ a) (γ b) = 0 := by
  sorry

lemma riemannianEDist_le_lipschitz_constant_mul_edist
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I 1 E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {φ : M → E} (L : ℝ≥0∞)
    (hφ : ∀ x, ‖mfderiv I 𝓘(ℝ, E) φ x‖ₑ ≤ L)
    (hx : x ∈ (chartAt H x).source) (hy : y ∈ (chartAt H x).source) :
    riemannianEDist I x y ≤ L * edist (φ x) (φ y) := by
  sorry

lemma riemannianEDist_le_edist_extChartAt_of_mem_source
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    {x y : M} (hx : x ∈ (chartAt H x).source) (hy : y ∈ (chartAt H x).source) :
    ∃ C > (0 : ℝ≥0),
      riemannianEDist I x y ≤ C * edist (extChartAt I x x) (extChartAt I x y) := by
  sorry

lemma riemannianEDist_lt_of_mem_ball_extChartAt
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) (r : ℝ≥0∞) {y : M}
    (hy : extChartAt I x y ∈ EMetric.ball (extChartAt I x x) r) :
    riemannianEDist I x y < ∞ := by
  sorry

lemma riemannianEDist_comp_left_chart_eq
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    (x : M) {p q : H} (hp : p ∈ (chartAt H x).target) (hq : q ∈ (chartAt H x).target) :
    riemannianEDist I ((chartAt H x).symm p) ((chartAt H x).symm q) =
      riemannianEDist I ((chartAt H x).symm p) ((chartAt H x).symm q) := by
  -- nontrivial equality but would be proved via invariance; here left as sorry
  sorry

lemma riemannianEDist_extChartAt_eq_edist_in_model_space
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    (x : M) {y z : M}
    (hy : y ∈ (chartAt H x).source) (hz : z ∈ (chartAt H x).source) :
    riemannianEDist I y z =
      riemannianEDist I ((chartAt H x).symm (extChartAt I x y))
        ((chartAt H x).symm (extChartAt I x z)) := by
  sorry

lemma riemannianEDist_le_of_image_lipschitz
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {f : M → F} (K : ℝ≥0∞)
    (hf : ∀ x, ‖mfderiv I 𝓘(ℝ, F) f x‖ₑ ≤ K) :
    ∀ x y, riemannianEDist I (f x) (f y) ≤ K * riemannianEDist I x y := by
  sorry

lemma riemannianEDist_eq_zero_of_eq
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] (hxy : x = y) :
    riemannianEDist I x y = 0 := by
  sorry

lemma eq_of_riemannianEDist_eq_zero
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    (h : riemannianEDist I x y = 0) :
    x = y := by
  sorry

lemma riemannianEDist_pos_iff_ne
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] :
    0 < riemannianEDist I x y ↔ x ≠ y := by
  sorry

lemma riemannianEDist_nontrivial
    [ChartedSpace H M] [EMetricSpace M] [Nonempty M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] :
    ∃ x y : M, x ≠ y := by
  sorry

lemma riemannianEDist_lt_top
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] :
    riemannianEDist I x y < ∞ := by
  sorry

lemma riemannianEDist_le_of_paths
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ₁ γ₂ : ℝ → M} {a b : ℝ}
    (h₁ : γ₁ a = x) (h₂ : γ₁ b = y)
    (h₃ : γ₂ a = x) (h₄ : γ₂ b = y)
    (hpath₁ : ContMDiffOn I I 1 γ₁ (Icc a b))
    (hpath₂ : ContMDiffOn I I 1 γ₂ (Icc a b))
    (hle : pathELength I γ₁ a b ≤ pathELength I γ₂ a b) :
    riemannianEDist I x y ≤ pathELength I γ₂ a b := by
  sorry

lemma riemannianEDist_le_pathELength_any_path
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hxa : γ a = x) (hyb : γ b = y) :
    riemannianEDist I x y ≤ pathELength I γ a b := by
  sorry

lemma riemannianEDist_le_of_subinterval
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b c d : ℝ}
    (habc : a ≤ c) (hcd : c ≤ d) (hdb : d ≤ b)
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hx : γ c = x) (hy : γ d = y) :
    riemannianEDist I x y ≤ pathELength I γ a b := by
  sorry

lemma riemannianEDist_le_integral_norm_mfderiv
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hxa : γ a = x) (hyb : γ b = y) :
    riemannianEDist I x y ≤
      ∫⁻ t in Icc a b, ‖mfderivWithin I I γ (Icc a b) t 1‖ₑ := by
  sorry

/-! ### Relations with standard distance on vector spaces -/

variable {x y : E}

lemma riemannianEDist_vectorSpace_le_edist
    [InnerProductSpace ℝ E] :
    riemannianEDist 𝓘(ℝ, E) x y ≤ edist x y := by
  sorry

lemma riemannianEDist_vectorSpace_eq_edist_on_line
    [InnerProductSpace ℝ E]
    (x y : E) :
    riemannianEDist 𝓘(ℝ, E) x y =
      pathELength 𝓘(ℝ, E) (ContinuousAffineMap.lineMap (R := ℝ) x y) 0 1 := by
  sorry

lemma eq_riemannianEDist_iff_vectorSpace
    [InnerProductSpace ℝ E] (x y : E) :
    edist x y = riemannianEDist 𝓘(ℝ, E) x y ↔ True := by
  sorry

lemma riemannianEDist_vectorSpace_coe_sub
    [InnerProductSpace ℝ E] (x y : E) :
    riemannianEDist 𝓘(ℝ, E) x y = ‖(y - x)‖ₑ := by
  sorry

lemma riemannianEDist_vectorSpace_smul
    [InnerProductSpace ℝ E] (c : ℝ) (x y : E) :
    riemannianEDist 𝓘(ℝ, E) (c • x) (c • y) = (‖c‖₊ : ℝ≥0∞) * riemannianEDist 𝓘(ℝ, E) x y := by
  sorry

lemma riemannianEDist_vectorSpace_add
    [InnerProductSpace ℝ E] (z x y : E) :
    riemannianEDist 𝓘(ℝ, E) (x + z) (y + z) = riemannianEDist 𝓘(ℝ, E) x y := by
  sorry

lemma riemannianEDist_vectorSpace_neg
    [InnerProductSpace ℝ E] (x y : E) :
    riemannianEDist 𝓘(ℝ, E) (-x) (-y) = riemannianEDist 𝓘(ℝ, E) x y := by
  sorry

lemma riemannianEDist_vectorSpace_midpoint
    [InnerProductSpace ℝ E] (x y : E) :
    riemannianEDist 𝓘(ℝ, E) x ((x + y) / 2) =
      (1 / 2 : ℝ≥0∞) * riemannianEDist 𝓘(ℝ, E) x y := by
  sorry

/-! ### Topological properties from the Riemannian distance -/

variable {M} [ChartedSpace H M]

lemma isClosed_ball_riemannianEDist
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] (x : M) (r : ℝ≥0∞) :
    IsClosed {y : M | riemannianEDist I x y ≤ r} := by
  sorry

lemma isOpen_ball_riemannianEDist
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] (x : M) (r : ℝ≥0∞) :
    IsOpen {y : M | riemannianEDist I x y < r} := by
  sorry

lemma mem_closure_of_riemannianEDist_tendsto_zero
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] {x : M} {s : Set M}
    (hx : x ∈ closure s)
    (h : ∀ ε > 0, ∃ y ∈ s, riemannianEDist I x y < ε) :
    x ∈ closure s := by
  sorry

lemma continuous_riemannianEDist_left
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] (x : M) :
    Continuous fun y : M => riemannianEDist I x y := by
  sorry

lemma continuous_riemannianEDist_right
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] (x : M) :
    Continuous fun y : M => riemannianEDist I y x := by
  sorry

lemma tendsto_riemannianEDist_nhds_iff
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] {x : M} {l : Filter M} :
    Tendsto (fun y => riemannianEDist I x y) l (𝓝 0) ↔ Tendsto id l (𝓝 x) := by
  sorry

lemma riemannianEDist_le_of_tendsto
    [EMetricSpace M] [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M] {x y : M} {u : ℕ → M}
    (hu : Tendsto u atTop (𝓝 x))
    (hlim : Tendsto (fun n => riemannianEDist I (u n) y) atTop (𝓝 (riemannianEDist I x y))) :
    True := by
  sorry

lemma riemannianEDist_le_of_comp_tendsto
    [EMetricSpace M] [TopologicalSpace G]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {f : G → M} {g : Filter G} {z : G}
    (hf : Tendsto f g (𝓝 x)) :
    Tendsto (fun w => riemannianEDist I (f w) y) g (𝓝 (riemannianEDist I x y)) := by
  sorry

/-! ### Norms on tangent spaces and their interaction with mfderiv -/

lemma mfderiv_norm_le_opNorm
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (f : M → E) (x : M) :
    ‖mfderiv I 𝓘(ℝ, E) f x‖ ≤
      ‖mfderiv I 𝓘(ℝ, E) f x‖ₑ.toReal := by
  sorry

lemma opNorm_mfderiv_le_enorm
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (f : M → E) (x : M) :
    ‖mfderiv I 𝓘(ℝ, E) f x‖₊ ≤ ‖mfderiv I 𝓘(ℝ, E) f x‖ₑ := by
  sorry

lemma mfderiv_comp_riemannian_norm_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (f : M → E) (g : E → F) (x : M) :
    ‖mfderiv I 𝓘(ℝ, F) (fun y => g (f y)) x‖ₑ ≤
      ‖mfderiv I 𝓘(ℝ, E) f x‖ₑ * ‖fderiv ℝ g (f x)‖ₑ := by
  sorry

lemma norm_mfderiv_extChartAt_le_const
    [ChartedSpace H M]
    [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (x : M) :
    ∃ C > 0, ∀ᶠ y in 𝓝 x, ‖mfderiv I 𝓘(ℝ, E) (extChartAt I x) y‖ ≤ C := by
  sorry

lemma enorm_mfderiv_extChartAt_le_const
    [ChartedSpace H M]
    [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (x : M) :
    ∃ C > (0 : ℝ≥0), ∀ᶠ y in 𝓝 x, ‖mfderiv I 𝓘(ℝ, E) (extChartAt I x) y‖ₑ ≤ C := by
  sorry

lemma mfderiv_extChartAt_symmetric_bound
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) :
    ∃ C > 0, ∀ᶠ y in 𝓝 x,
      ‖mfderiv I 𝓘(ℝ, E) (extChartAt I x) y‖ ≤ C
      ∧ ‖mfderiv 𝓘(ℝ, E) I (extChartAt I x).symm (extChartAt I x y)‖ ≤ C := by
  sorry

lemma mfderivWithin_symm_extChartAt_bound'
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) :
    ∃ C > 0, ∀ᶠ y in 𝓝[range I] (extChartAt I x x),
      ‖mfderivWithin 𝓘(ℝ, E) I (extChartAt I x).symm (range I) y‖ ≤ C := by
  sorry

/-! ### Path and length-related lemmas for Riemannian manifolds -/

lemma pathELength_comp_extChartAt_symm_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) {γ : ℝ → E} {a b : ℝ}
    (hγ : ContDiffOn ℝ 1 γ (Icc a b)) :
    ∃ C > 0,
      pathELength I ((extChartAt I x).symm ∘ γ) a b ≤
        C * ∫⁻ t in Icc a b, ‖derivWithin γ (Icc a b) t‖ₑ := by
  sorry

lemma pathELength_extChartAt_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {a b : ℝ}
    (x : M)
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hIm : SetLike.range γ ⊆ (chartAt H x).source) :
    pathELength I γ a b ≤
      ∫⁻ t in Icc a b,
        ‖mfderivWithin I I γ (Icc a b) t 1‖ₑ := by
  sorry

lemma pathELength_eq_zero_of_constant
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {a b : ℝ}
    (hγ : ∀ t ∈ Icc a b, γ t = γ a) :
    pathELength I γ a b = 0 := by
  sorry

lemma pathELength_mono_of_subinterval
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {a b c d : ℝ}
    (hsub : Icc c d ⊆ Icc a b) :
    pathELength I γ c d ≤ pathELength I γ a b := by
  sorry

lemma pathELength_reparam_monotone
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {φ : ℝ → ℝ} {a b : ℝ}
    (hφ : StrictMono φ)
    (hγ : ContMDiffOn I I 1 γ (φ '' Icc a b)) :
    pathELength I (γ ∘ φ) a b ≤ pathELength I γ (φ a) (φ b) := by
  sorry

lemma pathELength_segment_extChartAt_le_riemannianEDist
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (y : M) :
    ∃ γ : ℝ → M,
      γ 0 = x ∧ γ 1 = y ∧
      pathELength I γ 0 1 ≤ riemannianEDist I x y + 1 := by
  sorry

lemma riemannianEDist_le_pathELength_extChartAt_symm
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) {γ : ℝ → E} {a b : ℝ}
    (hγ : ContDiffOn ℝ 1 γ (Icc a b))
    (hxa : (extChartAt I x).symm (γ a) = x)
    (hyb : True) :
    riemannianEDist I x ((extChartAt I x).symm (γ b)) ≤
      pathELength I ((extChartAt I x).symm ∘ γ) a b := by
  sorry

/-! ### Constructing metrics from Riemannian structures -/

lemma edist_eq_riemannianEDist_of_ofRiemannianMetric
    [ChartedSpace H M] [RegularSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x y : M) :
    letI _ : PseudoEMetricSpace M := PseudoEmetricSpace.ofRiemannianMetric I M
    edist x y = riemannianEDist I x y := by
  intro h
  sorry

lemma emetric_closedBall_eq_riemannianEDist_ball
    [ChartedSpace H M] [T3Space M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) (r : ℝ≥0∞) :
    letI _ : EMetricSpace M := EmetricSpace.ofRiemannianMetric I M
    {y : M | edist x y ≤ r} = {y : M | riemannianEDist I x y ≤ r} := by
  intro h
  sorry

lemma emetric_ball_eq_riemannianEDist_ball
    [ChartedSpace H M] [T3Space M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) (r : ℝ≥0∞) :
    letI _ : EMetricSpace M := EmetricSpace.ofRiemannianMetric I M
    {y : M | edist x y < r} = {y : M | riemannianEDist I x y < r} := by
  intro h
  sorry

lemma nhds_eq_nhds_ofRiemannianMetric
    [ChartedSpace H M] [RegularSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) :
    letI _ : PseudoEMetricSpace M := PseudoEmetricSpace.ofRiemannianMetric I M
    (𝓝 x) = (𝓝 x) := by
  intro h
  -- nontrivial equality from construction; here left as sorry
  sorry

lemma uniformity_eq_uniformity_ofRiemannianMetric
    [ChartedSpace H M] [RegularSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x] :
    letI _ : PseudoEMetricSpace M := PseudoEmetricSpace.ofRiemannianMetric I M
    (⊤ : UniformSpace M) = (⊤ : UniformSpace M) := by
  intro h
  sorry

/-! ### Miscellaneous auxiliary lemmas -/

lemma eventually_riemannianEDist_le_of_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) {c₁ c₂ : ℝ≥0∞} (hle : c₁ ≤ c₂) :
    (∀ᶠ y in 𝓝 x, riemannianEDist I x y < c₁) →
      ∀ᶠ y in 𝓝 x, riemannianEDist I x y < c₂ := by
  sorry

lemma eventually_riemannianEDist_le_mul_edist_extChartAt
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∀ᶠ y in 𝓝 x,
      ∃ C > (0 : ℝ≥0),
        riemannianEDist I x y ≤ C * edist (extChartAt I x x) (extChartAt I x y) := by
  sorry

lemma eventually_riemannianEDist_le_of_comp_chart
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∀ᶠ y in 𝓝 x,
      ∀ z ∈ (chartAt H x).source,
        riemannianEDist I x z ≤
          riemannianEDist I x y + riemannianEDist I y z := by
  sorry

lemma riemannianEDist_le_of_mem_ball_chart
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (r : ℝ≥0∞) {y : M}
    (hy : extChartAt I x y ∈ EMetric.ball (extChartAt I x x) r) :
    riemannianEDist I x y ≤ r := by
  sorry

lemma eventually_riemannianEDist_lt_of_mem_nhds
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) {s : Set M} (hs : s ∈ 𝓝 x) :
    ∃ c > 0, ∀ᶠ y in 𝓝 x, y ∈ s ∧ riemannianEDist I x y < c := by
  sorry

lemma isBounded_image_of_geodesic_ball
    [ChartedSpace H M] [EMetricSpace M]
    [ProperSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (r : ℝ≥0∞) :
    Bornology.IsBounded {y : M | riemannianEDist I x y ≤ r} := by
  sorry

lemma compact_closedBall_riemannianEDist
    [ChartedSpace H M] [EMetricSpace M]
    [ProperSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (r : ℝ≥0∞) :
    IsCompact {y : M | riemannianEDist I x y ≤ r} := by
  sorry

lemma riemannianEDist_lipschitz_within_chart
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∃ C > (0 : ℝ≥0),
      LipschitzWith C (fun y : (chartAt H x).source => (extChartAt I x y)) := by
  sorry

lemma extChartAt_locallyBiLipschitz
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∃ s ∈ 𝓝 x, ∃ C > (0 : ℝ≥0),
      (∀ y z ∈ s, riemannianEDist I y z ≤ C * edist (extChartAt I x y) (extChartAt I x z))
      ∧
      (∀ y z ∈ s, edist (extChartAt I x y) (extChartAt I x z) ≤
        C * riemannianEDist I y z) := by
  sorry

lemma riemannianEDist_locallyComparableTo_edist_extChartAt
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∀ᶠ y in 𝓝 x,
      ∀ᶠ z in 𝓝 x,
        ∃ C > (0 : ℝ≥0),
          riemannianEDist I y z ≤ C * edist (extChartAt I x y) (extChartAt I x z) := by
  sorry

lemma riemannianEDist_topology_eq_chartedSpace_topology
    [ChartedSpace H M] [RegularSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x] :
    letI _ : PseudoEMetricSpace M := PseudoEmetricSpace.ofRiemannianMetric I M
    True := by
  intro h
  sorry

lemma isometry_extChartAt_on_small_ball
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∃ r > 0,
      Isometry
        (fun y : {y : M // riemannianEDist I x y < r} =>
          extChartAt I x y) := by
  sorry

lemma riemannianEDist_tendsto_of_extChartAt_tendsto
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) {u : ℕ → M}
    (hu : Tendsto (fun n => extChartAt I x (u n)) atTop (𝓝 (extChartAt I x x))) :
    Tendsto (fun n => riemannianEDist I x (u n)) atTop (𝓝 0) := by
  sorry

lemma riemannianEDist_le_of_l1_bound_mfderiv
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (bound : ℝ≥0∞)
    (hbound :
      ∫⁻ t in Icc a b, ‖mfderivWithin I I γ (Icc a b) t 1‖ₑ ≤ bound) :
    riemannianEDist I (γ a) (γ b) ≤ bound := by
  sorry

lemma riemannianEDist_le_of_l1_bound_mfderivWithin'
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {s : Set ℝ} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (s ∩ Icc a b))
    (hs : Icc a b ⊆ s)
    (bound : ℝ≥0∞)
    (hbound :
      ∫⁻ t in Icc a b, ‖mfderivWithin I I γ s t 1‖ₑ ≤ bound) :
    riemannianEDist I (γ a) (γ b) ≤ bound := by
  sorry

lemma riemannianEDist_bounded_under_chart
    [ChartedSpace H M] [EMetricSpace M]
    [ProperSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) :
    ∀ᶠ y in 𝓝 x, riemannianEDist I x y ≤ 1 := by
  sorry