import Mathlib

lemma convolution_exists_of_locallyIntegrable_left
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : MeasureTheory.LocallyIntegrable f μ)
  (hg : Continuous g) (hg_cpt : HasCompactSupport g) :
  MeasureTheory.ConvolutionExists f g L μ :=
by
  sorry

lemma convolution_exists_of_locallyIntegrable_right
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hg : MeasureTheory.LocallyIntegrable g μ)
  (hf : Continuous f) (hf_cpt : HasCompactSupport f) :
  MeasureTheory.ConvolutionExists f g L μ :=
by
  sorry

lemma convolution_exists_at_of_integrable_pair
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : Integrable f μ) (hg : Integrable g μ) (x : G) :
  MeasureTheory.ConvolutionExistsAt f g x L μ :=
by
  sorry

lemma convolution_integrable_of_integrable_pair
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : Integrable f μ) (hg : Integrable g μ) :
  Integrable (MeasureTheory.convolution f g L μ) μ :=
by
  sorry

lemma convolution_measurable_of_measurable
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : Measurable f) (hg : Measurable g) :
  Measurable (MeasureTheory.convolution f g L μ) :=
by
  sorry

lemma convolution_ae_stronglyMeasurable
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : AEStronglyMeasurable f μ) (hg : AEStronglyMeasurable g μ) :
  AEStronglyMeasurable (MeasureTheory.convolution f g L μ) μ :=
by
  sorry

lemma convolution_norm_le_convolution_norm_mul_opNorm
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') (x : G) :
  ‖(MeasureTheory.convolution f g L μ) x‖
    ≤ ‖L‖ * MeasureTheory.convolution (fun y => ‖f y‖) (fun y => ‖g y‖)
      (ContinuousLinearMap.mul ℝ ℝ) μ x :=
by
  sorry

lemma convolution_smul_left
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [SMul 𝕜 E] [SMul 𝕜 F] [IsScalarTower 𝕜 𝕜 E] [IsScalarTower 𝕜 𝕜 F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (c : 𝕜) (f : G → E) (g : G → E') :
  MeasureTheory.convolution (fun x => c • f x) g L μ
    = fun x => c • (MeasureTheory.convolution f g L μ x) :=
by
  sorry

lemma convolution_smul_right
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [SMul 𝕜 E'] [SMul 𝕜 F] [IsScalarTower 𝕜 𝕜 E'] [IsScalarTower 𝕜 𝕜 F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (c : 𝕜) (f : G → E) (g : G → E') :
  MeasureTheory.convolution f (fun x => c • g x) L μ
    = fun x => c • (MeasureTheory.convolution f g L μ x) :=
by
  sorry

lemma convolution_const_left
  {𝕜 G E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : 𝕜 →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G) (c : 𝕜) (g : G → E') :
  MeasureTheory.convolution (fun _ => c) g L μ
    = fun x => L c (∫ t, g (x - t) ∂μ) :=
by
  sorry

lemma convolution_const_right
  {𝕜 G E F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : E →L[𝕜] 𝕜 →L[𝕜] F)
  (μ : MeasureTheory.Measure G) (f : G → E) (c : 𝕜) :
  MeasureTheory.convolution f (fun _ => c) L μ
    = fun x => (∫ t, L (f t) c ∂μ) :=
by
  sorry

lemma convolution_zero_left
  {𝕜 G E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : 𝕜 →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G) (g : G → E') :
  MeasureTheory.convolution (fun _ => (0 : 𝕜)) g L μ = 0 :=
by
  sorry

lemma convolution_zero_right'
  {𝕜 G E F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : E →L[𝕜] 𝕜 →L[𝕜] F) (μ : MeasureTheory.Measure G) (f : G → E) :
  MeasureTheory.convolution f (fun _ => (0 : 𝕜)) L μ = 0 :=
by
  sorry

lemma convolution_sub_left
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f f' : G → E) (g : G → E')
  (h1 : MeasureTheory.ConvolutionExists f g L μ)
  (h2 : MeasureTheory.ConvolutionExists f' g L μ) :
  MeasureTheory.convolution (fun x => f x - f' x) g L μ
    = fun x => MeasureTheory.convolution f g L μ x
            - MeasureTheory.convolution f' g L μ x :=
by
  sorry

lemma convolution_sub_right'
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g g' : G → E')
  (h1 : MeasureTheory.ConvolutionExists f g L μ)
  (h2 : MeasureTheory.ConvolutionExists f g' L μ) :
  MeasureTheory.convolution f (fun x => g x - g' x) L μ
    = fun x => MeasureTheory.convolution f g L μ x
            - MeasureTheory.convolution f g' L μ x :=
by
  sorry

lemma convolution_tsupport_subset_add_tsupport
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [BorelSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  tsupport (MeasureTheory.convolution f g L μ) ⊆
    tsupport f + tsupport g :=
by
  sorry

lemma convolution_hasCompactSupport_of_both
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] [T1Space G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [BorelSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  {f : G → E} {g : G → E'}
  (hf : HasCompactSupport f) (hg : HasCompactSupport g) :
  HasCompactSupport (MeasureTheory.convolution f g L μ) :=
by
  sorry

lemma convolution_support_subset_closure_add
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] [T1Space G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [BorelSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  support (MeasureTheory.convolution f g L μ)
    ⊆ closure (support f + support g) :=
by
  sorry

lemma convolution_comp_left_homeomorph
  {𝕜 G H E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [TopologicalSpace H] [AddGroup H] [IsTopologicalAddGroup H]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [MeasurableSpace H]
  [BorelSpace G] [BorelSpace H]
  (e : H ≃ₜ G)
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  (MeasureTheory.convolution (fun x => f (e x)) (fun x => g (e x)) L (MeasureTheory.Measure.map e μ))
    = fun x => MeasureTheory.convolution f g L μ (e x) :=
by
  sorry

lemma convolution_comp_right_homeomorph
  {𝕜 G H E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [TopologicalSpace H] [AddGroup H] [IsTopologicalAddGroup H]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [MeasurableSpace H]
  [BorelSpace G] [BorelSpace H]
  (e : H ≃ₜ G)
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  (MeasureTheory.convolution f g L μ) ∘ e
    = MeasureTheory.convolution (fun x => f (e x)) (fun x => g (e x)) L (MeasureTheory.Measure.map e μ) :=
by
  sorry

lemma convolution_comp_translation_left
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [BorelSpace G] [NormedSpace ℝ F]
  [MeasureTheory.IsAddLeftInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') (a : G) :
  MeasureTheory.convolution (fun x => f (a + x)) g L μ
    = fun x => MeasureTheory.convolution f g L μ (a + x) :=
by
  sorry

lemma convolution_comp_translation_right'
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [BorelSpace G] [NormedSpace ℝ F]
  [MeasureTheory.IsAddLeftInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') (a : G) :
  MeasureTheory.convolution f (fun x => g (a + x)) L μ
    = fun x => MeasureTheory.convolution f g L μ (x + a) :=
by
  sorry

lemma convolution_symmetric_of_comm_and_even
  {𝕜 G E : Type*} [RCLike 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedSpace ℝ E]
  (μ : MeasureTheory.Measure G) [MeasureTheory.IsNegInvariant μ]
  (f g : G → 𝕜)
  (hf : ∀ x, f (-x) = f x) (hg : ∀ x, g (-x) = g x) :
  MeasureTheory.convolution f g (ContinuousLinearMap.mul 𝕜 𝕜) μ
    = MeasureTheory.convolution g f (ContinuousLinearMap.mul 𝕜 𝕜) μ :=
by
  sorry

lemma convolution_limit_of_approx_identity_uniform_on_compact
  {𝕜 G E : Type*} [RCLike 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.SFinite μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G) (L : 𝕜 →L[𝕜] E →L[𝕜] E)
  (K : Set G) (hK : IsCompact K)
  (φ : ℕ → G → 𝕜) (f : G → E)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_support : ∀ n, (MeasureTheory.support (φ n)) ⊆ Metric.ball 0 (1 / (n+1)))
  (hf : Continuous f) :
  Tendsto (fun n => MeasureTheory.convolution (φ n) f (ContinuousLinearMap.lsmul 𝕜 E) μ)
    atTop (𝓝[ K ] f) :=
by
  sorry

lemma convolution_Lp_exists_of_Lp_pair
  {p q : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (hpq : 1 / p.toReal + 1 / q.toReal = 1)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E p μ) (g : MeasureTheory.Lp E' q μ) :
  ∀ᵐ x ∂μ, MeasureTheory.ConvolutionExistsAt (fun y => f y) (fun y => g y) x L μ :=
by
  sorry

lemma convolution_in_Lr_of_Lp_Lq
  {p q r : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (hpq : 1 / p.toReal + 1 / q.toReal = 1 + 1 / r.toReal)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E p μ) (g : MeasureTheory.Lp E' q μ) :
  ∃ h : MeasureTheory.Lp F r μ,
    h =ᵐ[μ] (fun x => MeasureTheory.convolution (fun y => f y) (fun y => g y) L μ x) :=
by
  sorry

lemma convolution_continuous_of_L1_Lp
  {p : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [TopologicalSpace G] [NormedAddCommGroup G] [NormedSpace 𝕜 G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ] [MeasureTheory.IsNegInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E 1 μ) (g : MeasureTheory.Lp E' p μ) :
  Continuous (fun x => MeasureTheory.convolution (fun y => f y) (fun y => g y) L μ x) :=
by
  sorry

lemma convolution_L1_approx_identity_uniform_on_compact
  {𝕜 G E : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddLeftInvariant μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G)
  (φ : ℕ → G → 𝕜)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_tendsto : Tendsto (fun n => MeasureTheory.support (φ n)) atTop (𝓝 (0 : G)).smallSets)
  (f : G → E) (hf : Continuous f) (K : Set G) (hK : IsCompact K) :
  Tendsto (fun n x => (MeasureTheory.convolution (φ n) f (ContinuousLinearMap.lsmul 𝕜 E) μ x))
    atTop (𝓝[ K ] f) :=
by
  sorry

lemma convolution_comm_of_L_symmetric
  {𝕜 G E E' F : Type*} [RCLike 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.IsNegInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (L_symm : ∀ x y, L x y = (L.flip y) x)
  (f : G → E) (g : G → E') :
  MeasureTheory.convolution f g L μ = MeasureTheory.convolution g f L μ :=
by
  sorry

lemma convolution_assoc_general
  {𝕜 G E E' E'' F F' : Type*} [RCLike 𝕜]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.SFinite ν]
  [MeasureTheory.IsAddRightInvariant μ] [MeasureTheory.IsAddRightInvariant ν]
  [MeasurableAdd₂ G] [MeasurableNeg G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup E'']
  [NormedAddCommGroup F] [NormedAddCommGroup F']
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 E'']
  [NormedSpace 𝕜 F] [NormedSpace 𝕜 F'] [NormedSpace ℝ F] [NormedSpace ℝ F']
  (L₁ : E →L[𝕜] E' →L[𝕜] F) (L₂ : F →L[𝕜] E'' →L[𝕜] F')
  (L₃ : E →L[𝕜] F →L[𝕜] F') (L₄ : E' →L[𝕜] E'' →L[𝕜] F)
  (hL : ∀ x y z, L₂ (L₁ x y) z = L₃ x (L₄ y z))
  (f : G → E) (g : G → E') (k : G → E'') :
  MeasureTheory.convolution (MeasureTheory.convolution f g L₁ ν) k L₂ μ
    = MeasureTheory.convolution f (MeasureTheory.convolution g k L₄ μ) L₃ ν :=
by
  sorry

lemma convolution_congr_param
  {𝕜 G P E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ] [MeasurableAdd₂ G] [MeasurableNeg G]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  {f f' : P → G → E} {g g' : P → G → E'}
  (h1 : ∀ᵐ x ∂μ, ∀ p, f p x = f' p x)
  (h2 : ∀ᵐ x ∂μ, ∀ p, g p x = g' p x) :
  (fun p x => MeasureTheory.convolution (f p) (g p) L μ x)
    = fun p x => MeasureTheory.convolution (f' p) (g' p) L μ x :=
by
  sorry

lemma convolution_continuous_param_left
  {𝕜 G P E E' F : Type*} [RCLike 𝕜]
  [TopologicalSpace P] [NormedSpace 𝕜 P]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : P → G → E) (g : G → E')
  (hf : Continuous (fun p => f p)) (hg : Continuous g)
  (hf_loc : ∀ p, MeasureTheory.LocallyIntegrable (f p) μ)
  (hg_cpt : HasCompactSupport g) :
  Continuous fun (p : P) x => MeasureTheory.convolution (f p) g L μ x :=
by
  sorry

lemma convolution_continuous_param_right
  {𝕜 G P E E' F : Type*} [RCLike 𝕜]
  [TopologicalSpace P] [NormedSpace 𝕜 P]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : P → G → E')
  (hf : Continuous f) (hg : Continuous (fun p => g p))
  (hf_loc : MeasureTheory.LocallyIntegrable f μ)
  (hg_cpt : ∀ p, HasCompactSupport (g p)) :
  Continuous fun (p : P) x => MeasureTheory.convolution f (g p) L μ x :=
by
  sorry

lemma convolution_smooth_of_smooth_compact_support
  {𝕜 G E E' F : Type*} [RCLike 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.IsNegInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (n : ℕ∞)
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : ContDiff 𝕜 n f) (hg : ContDiff 𝕜 n g)
  (hf_cpt : HasCompactSupport f) (hg_cpt : HasCompactSupport g) :
  ContDiff 𝕜 n (MeasureTheory.convolution f g L μ) :=
by
  sorry

lemma convolution_real_hasDerivAt_twice_right
  {𝕜 E E' F : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure 𝕜) [MeasureTheory.IsAddLeftInvariant μ]
  (f : 𝕜 → E) (g : 𝕜 → E')
  (hf : MeasureTheory.LocallyIntegrable f μ)
  (hg : ContDiff 𝕜 2 g) (hg_cpt : HasCompactSupport g) (x₀ : 𝕜) :
  HasDerivAt (fun x => MeasureTheory.convolution f g L μ x)
    (MeasureTheory.convolution f (MeasureTheory.deriv (fun x => MeasureTheory.deriv g x)) L μ x₀) x₀ :=
by
  sorry

lemma posConvolution_measurable
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  [MeasurableSpace ℝ]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ)
  (hf : Measurable f) (hg : Measurable g) :
  Measurable (MeasureTheory.posConvolution f g L ν) :=
by
  sorry

lemma posConvolution_continuous_of_L1
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  [TopologicalSpace E] [TopologicalSpace E'] [TopologicalSpace F]
  [MeasurableSpace ℝ]
  [OpensMeasurableSpace ℝ]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ) [MeasureTheory.SFinite ν]
  (hf : IntegrableOn f (Set.Ioi 0) ν) (hg : IntegrableOn g (Set.Ioi 0) ν) :
  Continuous (MeasureTheory.posConvolution f g L ν) :=
by
  sorry

lemma posConvolution_support_subset_Ioi
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ) :
  support (MeasureTheory.posConvolution f g L ν) ⊆ Set.Ioi (0 : ℝ) :=
by
  sorry

lemma posConvolution_zero_left
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F) (ν : MeasureTheory.Measure ℝ) :
  MeasureTheory.posConvolution (fun _ => (0 : E)) g L ν = 0 :=
by
  sorry

lemma posConvolution_zero_right
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f : ℝ → E) (L : E →L[ℝ] E' →L[ℝ] F) (ν : MeasureTheory.Measure ℝ) :
  MeasureTheory.posConvolution f (fun _ => (0 : E')) L ν = 0 :=
by
  sorry

lemma posConvolution_add_left
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f f' : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ)
  (hf : IntegrableOn f (Set.Ioi 0) ν)
  (hf' : IntegrableOn f' (Set.Ioi 0) ν)
  (hg : IntegrableOn g (Set.Ioi 0) ν) :
  MeasureTheory.posConvolution (fun x => f x + f' x) g L ν
    = fun x => MeasureTheory.posConvolution f g L ν x
            + MeasureTheory.posConvolution f' g L ν x :=
by
  sorry

lemma posConvolution_add_right
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f : ℝ → E) (g g' : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ)
  (hf : IntegrableOn f (Set.Ioi 0) ν)
  (hg : IntegrableOn g (Set.Ioi 0) ν)
  (hg' : IntegrableOn g' (Set.Ioi 0) ν) :
  MeasureTheory.posConvolution f (fun x => g x + g' x) L ν
    = fun x => MeasureTheory.posConvolution f g L ν x
            + MeasureTheory.posConvolution f g' L ν x :=
by
  sorry

lemma posConvolution_mono_right
  (f : ℝ → ℝ) (g g' : ℝ → ℝ)
  (ν : MeasureTheory.Measure ℝ)
  (hf_nonneg : ∀ x, 0 ≤ f x)
  (hg_le : ∀ x, g x ≤ g' x)
  (Hint : ∀ x, IntegrableOn (fun t => f t * g (x - t)) (Set.Icc 0 x) ν)
  (Hint' : ∀ x, IntegrableOn (fun t => f t * g' (x - t)) (Set.Icc 0 x) ν) :
  ∀ x, MeasureTheory.posConvolution f g (ContinuousLinearMap.mul ℝ ℝ) ν x
      ≤ MeasureTheory.posConvolution f g' (ContinuousLinearMap.mul ℝ ℝ) ν x :=
by
  sorry

lemma posConvolution_translation_invariant
  {E E' F : Type*}
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (f : ℝ → E) (g : ℝ → E') (L : E →L[ℝ] E' →L[ℝ] F)
  (ν : MeasureTheory.Measure ℝ) [MeasureTheory.IsAddLeftInvariant ν]
  (a : ℝ) :
  MeasureTheory.posConvolution (fun x => f (x + a)) (fun x => g (x + a)) L ν
    = fun x => MeasureTheory.posConvolution f g L ν (x + a) :=
by
  sorry

lemma convolution_compLinear_isometry
  {𝕜 G E E' F F₂ : Type*} [RCLike 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F] [NormedAddCommGroup F₂]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace 𝕜 F₂]
  [NormedSpace ℝ F] [NormedSpace ℝ F₂]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (T : F →L[𝕜] F₂) (hT : Isometry T)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  T ∘ MeasureTheory.convolution f g L μ
    = MeasureTheory.convolution f g (T.compL L) μ :=
by
  sorry

lemma convolution_eq_zero_of_disjoint_supports
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : G → E) (g : G → E')
  (hdisj : Disjoint (support f) (support g)) :
  MeasureTheory.convolution f g L μ = 0 :=
by
  sorry

lemma convolution_eq_integral_comp_sub
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : G → E) (g : G → E') (x : G) :
  MeasureTheory.convolution f g L μ x
    = ∫ t, L (f (x - t)) (g t) ∂μ :=
by
  sorry

lemma convolution_tendsto_ae_of_L1_approx
  {𝕜 G E : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddLeftInvariant μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G)
  (φ : ℕ → G → 𝕜)
  (f : G → E)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_L1 : ∀ n, Integrable (φ n) μ)
  (hφ_tendsto0 : Tendsto (fun n => MeasureTheory.support (φ n)) atTop (𝓝 (0 : G)).smallSets)
  (hf : Integrable f μ) :
  (MeasureTheory.convolution (φ ·) f (ContinuousLinearMap.lsmul 𝕜 E) μ)
    ⟶ᵐ[μ] f :=
by
  sorry

lemma convolution_comp_deriv_left_real
  {𝕜 E E' F : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure 𝕜) [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.IsNegInvariant μ]
  (f : 𝕜 → E) (g : 𝕜 → E')
  (hf : ContDiff 𝕜 1 f) (hg : MeasureTheory.LocallyIntegrable g μ)
  (hf_cpt : HasCompactSupport f) :
  deriv (fun x => MeasureTheory.convolution f g L μ x)
    = fun x => MeasureTheory.convolution (deriv f) g L μ x :=
by
  sorry