import Mathlib

lemma condExp_ae_eq_of_sub_ae_eq_zero {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {f g : α → E} (hm : m ≤ m₀)
    (hfg : μ[(f - g)|m] =ᵐ[μ] 0) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_eq_ae_of_integrable_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {f : α → E} (hm : m ≤ m₀)
    [SigmaFinite (μ.trim hm)] (hf : Integrable f μ)
    (hfm : AEStronglyMeasurable[m] f μ) :
    μ[f|m] =ᵐ[μ] f := by
  sorry

lemma condExp_eq_self_of_integrable_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : Integrable f μ) (hfm : StronglyMeasurable[m] f) :
    μ[f|m] = f := by
  sorry

lemma condExp_congr {α E 𝕜} [RCLike 𝕜] {m m₀ : MeasurableSpace α}
    {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E} (hfg : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_indicator_of_measurableSet {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → E) :
    μ[s.indicator f|m] =ᵐ[μ] s.indicator (μ[f|m]) := by
  sorry

lemma condExp_indicator_const_of_measurableSet {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {s : Set α} (hs : MeasurableSet[m] s) (c : E) :
    μ[s.indicator fun _ ↦ c|m] =ᵐ[μ] s.indicator fun _ ↦ c := by
  sorry

lemma condExp_mul_indicator_of_measurableSet {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[fun x ↦ f x * s.indicator 1 x|m] =ᵐ[μ]
      fun x ↦ μ[f|m] x * s.indicator 1 x := by
  sorry

lemma condExp_indicator_le_condExp {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[s.indicator f|m] ≤ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_le_condExp_indicator_compl {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[f|m] ≤ᵐ[μ] μ[sᶜ.indicator f|m] + μ[s.indicator f|m] := by
  sorry

lemma condExp_add_const (α E 𝕜) [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) (c : E) :
    μ[fun x ↦ f x + c|m] =ᵐ[μ] μ[f|m] + μ[fun _ : α ↦ c|m] := by
  sorry

lemma condExp_const_smul (α E 𝕜) [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) (c : ℝ) :
    μ[fun x ↦ c • f x|m] =ᵐ[μ] c • μ[f|m] := by
  sorry

lemma condExp_integrable_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E} (hf : Integrable f μ) (hg : Integrable g μ)
    (hfg : μ[f|m] =ᵐ[μ] μ[g|m]) :
    ∫ x, f x ∂μ = ∫ x, g x ∂μ := by
  sorry

lemma condExp_unique_ae_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E}
    (hgm : AEStronglyMeasurable[m] g μ)
    (hgint : Integrable g μ)
    (hint : ∀ s, MeasurableSet[m] s → ∫ x in s, g x ∂μ = ∫ x in s, f x ∂μ) :
    g =ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_comp_subtype_val {α β E 𝕜} [RCLike 𝕜]
    {mβ : MeasurableSpace β} {μ : Measure β}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {s : Set β} {f : β → E} :
    μ[fun x ↦ f x|mβ.comap (Subtype.val : s → β)] ∘ (Subtype.val) =
      fun x : s ↦ μ[f|mβ] x := by
  sorry

lemma condExp_comp_preimage {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : β → α) (g : α → E) :
    μ[g ∘ f|mβ.comap f] = fun x ↦ μ[g|mα] (f x) := by
  sorry

lemma condExp_ae_eq_condExp_of_le {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hm₁₂ : m₁ ≤ m₂) (hm₂₀ : m₂ ≤ m₀) [SigmaFinite (μ.trim hm₂₀)]
    (f : α → E) :
    μ[μ[f|m₂]|m₁] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_condExp_idem {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SigmaFinite (μ.trim (le_of_eq rfl))] (f : α → E) :
    μ[μ[f|m]|m] =ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_condExp_eq_condExp_sup {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SigmaFinite (μ.trim (sup_le_iff.mp ?_).2)]
    (f : α → E) :
    μ[μ[f|m₁]|sup m₁ m₂] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_sup_le {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|m₁] =ᵐ[μ] μ[f|sup m₁ m₂] := by
  sorry

lemma condExp_inf_le_ae {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[μ[f|m₁]|inf m₁ m₂] =ᵐ[μ] μ[μ[f|m₂]|inf m₁ m₂] := by
  sorry

lemma condExp_le_LpNorm {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    (f : α → 𝕜) :
    ∥μ[f|m]∥₊ ≤ ∥f∥₊ := by
  sorry

lemma condExp_norm_le_norm {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ‖μ[f|m]‖ ≤ᵐ[μ] μ[fun x ↦ ‖f x‖|m] := by
  sorry

lemma condExp_norm_le_ae_norm {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    (fun x ↦ ‖μ[f|m] x‖) ≤ᵐ[μ] μ[fun x ↦ ‖f x‖|m] := by
  sorry

lemma condExp_real_nonneg_of_nonneg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ)
    (hf : 0 ≤ᵐ[μ] f) :
    0 ≤ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_real_nonpos_of_nonpos {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ)
    (hf : f ≤ᵐ[μ] 0) :
    μ[f|m] ≤ᵐ[μ] 0 := by
  sorry

lemma condExp_real_mono {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hfg : f ≤ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_indicator_nonneg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (f : α → ℝ)
    (hf : 0 ≤ᵐ[μ] f) :
    0 ≤ᵐ[μ] μ[s.indicator f|m] := by
  sorry

lemma condExp_map_measure {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T : α → β) (f : β → E) :
    (Measure.map T μ)[f|mβ] ∘ T = μ[f ∘ T|m₀α] := by
  sorry

lemma condExp_comp_isometry {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T : α ≃ᵢ β) (f : β → E) :
    μ[f ∘ T|m₀α] = μ[f|mβ] ∘ T := by
  sorry

lemma condExp_comp_measurableEmbedding {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (e : β ↪ α) (he : MeasurableEmbedding e) (f : α → E) :
    μ[f ∘ e|mβ] = μ[f|m₀α] ∘ e := by
  sorry

lemma condExp_smul_measurable_fun {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedSpace 𝕜 E] [NormedAddCommGroup E] [CompleteSpace E]
    (g : α → 𝕜) (hg : AEStronglyMeasurable[m] g μ)
    (f : α → E) :
    μ[fun x ↦ g x • f x|m] =ᵐ[μ] fun x ↦ g x • μ[f|m] x := by
  sorry

lemma condExp_mul_measurable_fun {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    (g : α → 𝕜) (hg : AEStronglyMeasurable[m] g μ)
    (f : α → 𝕜) :
    μ[fun x ↦ g x * f x|m] =ᵐ[μ] fun x ↦ g x * μ[f|m] x := by
  sorry

lemma condExp_comp_ae_eq {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T₁ T₂ : α → β) (hT : T₁ =ᵐ[μ] T₂) (f : β → E) :
    μ[f ∘ T₁|m₀α] =ᵐ[μ] μ[f ∘ T₂|m₀α] := by
  sorry

lemma condExp_prod_space {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α} {ν : Measure β}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α × β → E) (m : MeasurableSpace (α × β)) :
    (μ.prod ν)[f|m] = fun x ↦ (μ.prod ν)[f|m] x := by
  sorry

lemma condExp_fst_sigmaAlgebra {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure (α × β)}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α × β → E) :
    μ[f|(MeasurableSpace.comap Prod.fst (mα))] =ᵐ[μ] μ[f|mα.comap Prod.fst] := by
  sorry

lemma condExp_snd_sigmaAlgebra {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure (α × β)}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α × β → E) :
    μ[f|(MeasurableSpace.comap Prod.snd (mβ))] =ᵐ[μ] μ[f|mβ.comap Prod.snd] := by
  sorry

lemma condExp_ite {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (s : Set α) (hs : MeasurableSet[m] s) (f g : α → E) :
    μ[fun x ↦ if x ∈ s then f x else g x|m] =ᵐ[μ]
      fun x ↦ if x ∈ s then μ[f|m] x else μ[g|m] x := by
  sorry

lemma condExp_ite_indicator {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (s : Set α) (f g : α → E) :
    μ[fun x ↦ (s.indicator f x + sᶜ.indicator g x)|m] =ᵐ[μ]
      s.indicator (μ[f|m]) + sᶜ.indicator (μ[g|m]) := by
  sorry

lemma condExp_add_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f₁ f₂ g₁ g₂ : α → E}
    (h₁ : f₁ =ᵐ[μ] g₁) (h₂ : f₂ =ᵐ[μ] g₂) :
    μ[f₁ + f₂|m] =ᵐ[μ] μ[g₁ + g₂|m] := by
  sorry

lemma condExp_smul_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedSpace ℝ E] [NormedAddCommGroup E] [CompleteSpace E]
    {f g : α → E} (c : ℝ) (h : f =ᵐ[μ] g) :
    μ[c • f|m] =ᵐ[μ] μ[c • g|m] := by
  sorry

lemma condExp_neg_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E} (h : f =ᵐ[μ] g) :
    μ[-f|m] =ᵐ[μ] μ[-g|m] := by
  sorry

lemma condExp_sub_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f₁ f₂ g₁ g₂ : α → E}
    (h₁ : f₁ =ᵐ[μ] g₁) (h₂ : f₂ =ᵐ[μ] g₂) :
    μ[f₁ - f₂|m] =ᵐ[μ] μ[g₁ - g₂|m] := by
  sorry

lemma condExp_nonneg_of_le {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : 0 ≤ᵐ[μ] f) :
    0 ≤ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_nonpos_of_ge {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : f ≤ᵐ[μ] 0) :
    μ[f|m] ≤ᵐ[μ] 0 := by
  sorry

lemma condExp_abs_le_condExp_norm {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    (fun x ↦ ‖μ[f|m] x‖) ≤ᵐ[μ] μ[fun x ↦ ‖f x‖|m] := by
  sorry

lemma condExp_integral_eq_integral {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, μ[f|m] x ∂μ = ∫ x, f x ∂μ := by
  sorry

lemma condExp_integral_sub_condExp {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, (f x - μ[f|m] x) ∂μ = 0 := by
  sorry

lemma condExp_integral_sub_condExp_eq_zero {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ∫ x, (f x - μ[f|m] x) ∂μ = 0 := by
  sorry

lemma condExp_norm_sq_integrable {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    Integrable (fun x ↦ ‖μ[f|m] x‖^2) μ := by
  sorry

lemma condExp_norm_sq_le_norm_sq {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ∫ x, ‖μ[f|m] x‖^2 ∂μ ≤ ∫ x, ‖f x‖^2 ∂μ := by
  sorry

lemma condExp_L2_isometry_on_subspace {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    (∫ x, ‖μ[f|m] x - f x‖^2 ∂μ) =
      (∫ x, ‖f x‖^2 ∂μ) - (∫ x, ‖μ[f|m] x‖^2 ∂μ) := by
  sorry

lemma condExp_eq_zero_of_ae_zero_on_subsigma {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f : α → E} (hf : f =ᵐ[μ] 0) :
    μ[f|m] =ᵐ[μ] 0 := by
  sorry

lemma condExp_eq_zero_of_integral_zero_on_measurableSets {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f : α → ℝ} (hgm : AEStronglyMeasurable[m] f μ)
    (hint : ∀ s, MeasurableSet[m] s → ∫ x in s, f x ∂μ = 0) :
    μ[f|m] =ᵐ[μ] 0 := by
  sorry

lemma condExp_indicator_eq_condExp_on {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (f : α → ℝ) :
    μ[s.indicator f|m] =ᵐ[μ] s.indicator (μ[f|m]) := by
  sorry

lemma condExp_indicator_compl_eq_condExp_on_compl {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (f : α → ℝ) :
    μ[sᶜ.indicator f|m] =ᵐ[μ] sᶜ.indicator (μ[f|m]) := by
  sorry

lemma condExp_indicator_union {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s t : Set α) (f : α → ℝ) :
    μ[(s ∪ t).indicator f|m] =ᵐ[μ]
      s.indicator (μ[f|m]) + t.indicator (μ[f|m]) -
        (s ∩ t).indicator (μ[f|m]) := by
  sorry

lemma condExp_indicator_inter {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s t : Set α) (f : α → ℝ) :
    μ[(s ∩ t).indicator f|m] =ᵐ[μ]
      s.indicator (t.indicator (μ[f|m])) := by
  sorry

lemma condExp_bound_of_bound {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (B : ℝ) (hf : ∀ᵐ x ∂μ, |f x| ≤ B) :
    ∀ᵐ x ∂μ, |μ[f|m] x| ≤ B := by
  sorry

lemma condExp_abs_le_essSup {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∀ᵐ x ∂μ, |μ[f|m] x| ≤ essSup (fun x ↦ |f x|) μ := by
  sorry

lemma condExp_abs_le_essSup_of_nonempty {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NeZero μ]
    (f : α → ℝ) :
    ∀ᵐ x ∂μ, |μ[f|m] x| ≤ essSup (fun x ↦ |f x|) μ := by
  sorry

lemma condExp_sup_eq_ae {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|sup m₁ m₂] =ᵐ[μ] μ[f|sup m₂ m₁] := by
  sorry

lemma condExp_inf_eq_ae {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|inf m₁ m₂] =ᵐ[μ] μ[f|inf m₂ m₁] := by
  sorry

lemma condExp_eq_of_forall_integral_mul_indicator_eq {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hf : Integrable f μ) (hg : Integrable g μ)
    (hgm : AEStronglyMeasurable[m] g μ)
    (h : ∀ s, MeasurableSet[m] s →
      ∫ x in s, f x ∂μ = ∫ x in s, g x ∂μ) :
    μ[f|m] =ᵐ[μ] g := by
  sorry

lemma condExp_eq_zero_iff_integral_zero {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f : α → ℝ}
    (hf : AEStronglyMeasurable[m] f μ) :
    μ[f|m] =ᵐ[μ] 0 ↔
      ∀ s, MeasurableSet[m] s → ∫ x in s, f x ∂μ = 0 := by
  sorry

lemma condExp_sub_eq_zero_iff {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hf : AEStronglyMeasurable[m] f μ)
    (hg : AEStronglyMeasurable[m] g μ) :
    μ[f - g|m] =ᵐ[μ] 0 ↔
      ∀ s, MeasurableSet[m] s → ∫ x in s, f x ∂μ = ∫ x in s, g x ∂μ := by
  sorry

lemma condExp_invariance_under_translation {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (c : ℝ) :
    μ[fun x ↦ f x + c|m] =ᵐ[μ] μ[f|m] + μ[fun _ : α ↦ c|m] := by
  sorry

lemma condExp_invariance_under_neg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    μ[fun x ↦ -f x|m] =ᵐ[μ] -μ[f|m] := by
  sorry

lemma condExp_invariance_under_add_const {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (c : ℝ) :
    μ[fun x ↦ f x + c|m] =ᵐ[μ] μ[f|m] + μ[fun _ : α ↦ c|m] := by
  sorry

lemma condExp_of_integrable_eq_condExpL1 {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : Integrable f μ) :
    μ[f|m] =ᵐ[μ] condExpL1 hm μ f := by
  sorry

lemma condExp_ae_eq_condExp_of_integrable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f g : α → E} (hf : Integrable f μ) (hfg : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_eq_integral_on_univ {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (f : α → ℝ) :
    μ[f|⊥] = fun _ ↦ ∫ x, f x ∂μ := by
  sorry

lemma condExp_of_measurableSet_eq_indicator {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (hs : MeasurableSet[m] s) :
    μ[s.indicator (fun _ : α ↦ (1 : ℝ))|m] = s.indicator (fun _ : α ↦ (1 : ℝ)) := by
  sorry

lemma condExp_of_measurableSet_eq_prob {α}
    [IsProbabilityMeasure (μ : Measure α)]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (hs : MeasurableSet[m] s) :
    μ[s.indicator (fun _ : α ↦ (1 : ℝ))|⊥] =
      fun _ ↦ μ.real s := by
  sorry

lemma condExp_nonneg_integral_le_integral {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : 0 ≤ᵐ[μ] f) :
    ∫ x, μ[f|m] x ∂μ ≤ ∫ x, f x ∂μ := by
  sorry

lemma condExp_average_eq_integral {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (f : α → ℝ) :
    μ[f|⊥] = fun _ ↦ ∫ x, f x ∂μ := by
  sorry

lemma condExp_indicator_const_eq_mul_prob {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (s : Set α) (c : ℝ) :
    μ[s.indicator fun _ ↦ c|⊥] =
      fun _ ↦ c * μ.real s := by
  sorry

lemma condExp_indicator_const_eq_smul_prob {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (s : Set α) (c : ℝ) :
    μ[s.indicator fun _ ↦ c|⊥] =
      fun _ ↦ μ.real s • c := by
  sorry

lemma condExp_mono_measurableSpace {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hf : Integrable (f := fun x : α ↦ (0 : E)) μ)
    (hm : m₁ ≤ m₂) (f : α → E) :
    μ[f|m₂] =ᵐ[μ] μ[μ[f|m₂]|m₁] := by
  sorry

lemma condExp_monotone_in_sigmaAlg {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hf : Integrable (f := fun x : α ↦ (0 : E)) μ)
    (hm : m₁ ≤ m₂) (f : α → E) :
    μ[f|m₁] =ᵐ[μ] μ[μ[f|m₂]|m₁] := by
  sorry

lemma condExp_iterate_tower {α E}
    {m₁ m₂ m₃ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hm₁₂ : m₁ ≤ m₂) (hm₂₃ : m₂ ≤ m₃) (hm₃₀ : m₃ ≤ m₀)
    [SigmaFinite (μ.trim hm₃₀)]
    (f : α → E) :
    μ[μ[μ[f|m₃]|m₂]|m₁] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_norm_le_condExp_abs {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    (fun x ↦ |μ[f|m] x|) ≤ᵐ[μ] μ[fun x ↦ |f x||m] := by
  sorry

lemma condExp_pos_of_pos {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : 0 <ᵐ[μ] f) :
    0 <ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_strictMono {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hfg : f <ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_mono_on_nonneg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hf : 0 ≤ᵐ[μ] f) (hfg : f ≤ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_int_sub_condExp_eq_zero {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, (μ[f|m] x - f x) ∂μ = 0 := by
  sorry

lemma condExp_bound_integral_abs_le_integral_abs {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, |μ[f|m] x| ∂μ ≤ ∫ x, |f x| ∂μ := by
  sorry
