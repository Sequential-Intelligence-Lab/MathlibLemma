import Mathlib

lemma condExp_congr (m m' : MeasurableSpace α) (h : m = m') (f : α → E) :
    μ[f|m] = μ[f|m'] := by
  sorry

lemma condExp_congr_measure (m : MeasurableSpace α) (μ ν : Measure α)
    (h : μ = ν) (f : α → E) :
    μ[f|m] = ν[f|m] := by
  sorry

lemma condExp_eq_self_of_measurable (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : AEStronglyMeasurable[m] f μ) (hfi : Integrable f μ) :
    μ[f|m] =ᵐ[μ] f := by
  sorry

lemma condExp_stronglyMeasurable (m : MeasurableSpace α) :
    StronglyMeasurable[m] (μ[f|m]) := by
  sorry

lemma condExp_congr_set (m : MeasurableSpace α) (f g : α → E)
    (h : {x | f x ≠ g x} ⊆ s) (hs : μ s = 0) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_congr_ae_restrict (m : MeasurableSpace α) (hfg : f =ᵐ[μ.restrict s] g) :
    (μ.restrict s)[f|m] =ᵐ[μ.restrict s] (μ.restrict s)[g|m] := by
  sorry

lemma condExp_indicator (m : MeasurableSpace α) (hf : Integrable f μ)
    (hs : MeasurableSet s) :
    μ[s.indicator f|m] =ᵐ[μ] s.indicator (μ[f|m]) := by
  sorry

lemma condExp_indicator_le (m : MeasurableSpace α) {s t : Set α}
    (hs : s ⊆ t) (ht : MeasurableSet t) (hf : Integrable f μ) :
    μ[s.indicator f|m] ≤ᵐ[μ] μ[t.indicator f|m] := by
  sorry

lemma condExp_mono_measurableSet (m : MeasurableSpace α) {s t : Set α}
    (hs : MeasurableSet[m] s) (ht : MeasurableSet[m] t) (hsubset : s ⊆ t) :
    ∫ x in s, μ[f|m] x ∂μ ≤ ∫ x in t, μ[f|m] x ∂μ := by
  sorry

lemma condExp_eq_zero_ae_of_integral_zero (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    (hf : Integrable f μ)
    (h : ∀ s, MeasurableSet[m] s → μ s < ∞ → ∫ x in s, f x ∂μ = 0) :
    μ[f|m] =ᵐ[μ] 0 := by
  sorry

lemma condExp_ae_eq_of_integral_eq (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    (hf : Integrable f μ) (hg : Integrable g μ)
    (h : ∀ s, MeasurableSet[m] s → μ s < ∞ → ∫ x in s, f x ∂μ = ∫ x in s, g x ∂μ) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_add_const (m : MeasurableSpace α) (hf : Integrable f μ) (c : E) :
    μ[(fun x => f x + c)|m] =ᵐ[μ] μ[f|m] + fun _ => c := by
  sorry

lemma condExp_const_add (m : MeasurableSpace α) (hf : Integrable f μ) (c : E) :
    μ[(fun x => c + f x)|m] =ᵐ[μ] fun _ => c + μ[f|m] x := by
  sorry

lemma condExp_sub_const (m : MeasurableSpace α) (hf : Integrable f μ) (c : E) :
    μ[(fun x => f x - c)|m] =ᵐ[μ] μ[f|m] - fun _ => c := by
  sorry

lemma condExp_const_sub (m : MeasurableSpace α) (hf : Integrable f μ) (c : E) :
    μ[(fun x => c - f x)|m] =ᵐ[μ] fun _ => c - μ[f|m] x := by
  sorry

lemma condExp_comp_subtype (m : MeasurableSpace α) (s : Set α)
    (f : s → E) (μs : Measure s) :
    μs[(fun x => f x)|m.comap Subtype.val] =
      fun x => μ[(fun y => f ⟨y, ?_⟩)|m] x := by
  sorry

lemma condExp_restrict (m : MeasurableSpace α) (s : Set α) :
    (μ.restrict s)[f|m] =ᵐ[μ.restrict s] μ[f|m] := by
  sorry

lemma condExp_restrict_of_measurableSet (m : MeasurableSpace α)
    (hs : MeasurableSet s) :
    (μ.restrict s)[f|m] =ᵐ[μ.restrict s] μ[f|m] := by
  sorry

lemma condExp_trim (hm : m ≤ m₀) (f : α → E) :
    (μ.trim hm)[f|m] = μ[f|m] := by
  sorry

lemma condExp_ae_eq_of_trim (hm : m ≤ m₀) (f : α → E) :
    (μ.trim hm)[f|m] =ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_eq_zero_of_ae_eq_zero (m : MeasurableSpace α)
    (h : f =ᵐ[μ] 0) :
    μ[f|m] =ᵐ[μ] 0 := by
  sorry

lemma condExp_ae_eq_of_ae_eq (m : MeasurableSpace α)
    (hfg : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_comp_measurable (m : MeasurableSpace α) {β' : Type*}
    [NormedAddCommGroup β'] [NormedSpace ℝ β']
    (T : E →L[ℝ] β') (hf : Integrable f μ) :
    μ[(fun x => T (f x))|m] =ᵐ[μ] fun x => T (μ[f|m] x) := by
  sorry

lemma condExp_comp_bilinear {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (m : MeasurableSpace α) (B : E →L[ℝ] F →L[ℝ] E)
    (hf : Integrable f μ) (hg : Integrable g μ) :
    μ[(fun x => B (f x) (g x))|m] =ᵐ[μ] μ[(fun x => B (μ[f|m] x) (g x))|m] := by
  sorry

lemma condExp_mul [NormedRing E] (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ)
    (hgm : AEStronglyMeasurable[m] g μ) :
    μ[(fun x => f x * g x)|m] =ᵐ[μ] fun x => μ[f|m] x * g x := by
  sorry

lemma condExp_mul_left [NormedRing E] (m : MeasurableSpace α)
    (hf : Integrable f μ) (hfm : AEStronglyMeasurable[m] f μ) :
    μ[(fun x => f x * g x)|m] =ᵐ[μ] fun x => f x * μ[g|m] x := by
  sorry

lemma condExp_mul_right [NormedRing E] (m : MeasurableSpace α)
    (hg : Integrable g μ) (hgm : AEStronglyMeasurable[m] g μ) :
    μ[(fun x => f x * g x)|m] =ᵐ[μ] fun x => μ[f|m] x * g x := by
  sorry

lemma condExp_norm_le (m : MeasurableSpace α) :
    ‖μ[f|m] x‖ ≤ μ[fun y => ‖f y‖|m] x := by
  sorry

lemma condExp_norm_le_integrable (m : MeasurableSpace α)
    (hf : Integrable f μ) :
    ‖μ[f|m] x‖ ≤ μ[fun y => ‖f y‖|m] x := by
  sorry

lemma condExp_abs_le {E := ℝ} (m : MeasurableSpace α) :
    |μ[f|m] x| ≤ μ[fun y => |f y||m] x := by
  sorry

lemma condExp_integrable_of_integrable (m : MeasurableSpace α)
    (hf : Integrable f μ) : Integrable (μ[f|m]) μ := by
  sorry

lemma condExp_mem_closure_range (m : MeasurableSpace α) :
    μ[f|m] ∈ closure {g : α → E | AEStronglyMeasurable[m] g μ} := by
  sorry

lemma condExp_of_measurableSet_eq (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {A B : Set α} (hA : MeasurableSet[m] A) (hB : MeasurableSet[m] B)
    (hAB : A = B) :
    μ[A.indicator f|m] =ᵐ[μ] μ[B.indicator f|m] := by
  sorry

lemma condExp_ae_eq_of_measurableSpace_le {m₁ m₂ : MeasurableSpace α}
    (h : m₁ ≤ m₂) :
    μ[f|m₁] =ᵐ[μ] μ[μ[f|m₂]|m₁] := by
  sorry

lemma condExp_condExp_ae_eq_of_le {m₁ m₂ : MeasurableSpace α}
    (h : m₁ ≤ m₂) :
    μ[μ[f|m₂]|m₁] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_ae_eq_bot_of_measurable (hf : AEStronglyMeasurable[⊥] f μ)
    (hfint : Integrable f μ) :
    μ[f|⊥] =ᵐ[μ] μ[f|⊥] := by
  sorry

lemma condExp_sup {m₁ m₂ : MeasurableSpace α}
    (hf : Integrable f μ) [SigmaFinite (μ.trim (le_sup_left : m₁ ≤ m₁ ⊔ m₂))] :
    μ[f|m₁ ⊔ m₂] =ᵐ[μ] μ[μ[f|m₂]|m₁ ⊔ m₂] := by
  sorry

lemma condExp_inf {m₁ m₂ : MeasurableSpace α}
    (hf : Integrable f μ)
    [SigmaFinite (μ.trim (inf_le_left : m₁ ⊓ m₂ ≤ m₁))] :
    μ[f|m₁ ⊓ m₂] =ᵐ[μ] μ[μ[f|m₁]|m₁ ⊓ m₂] := by
  sorry

lemma condExp_le_of_nonpos (m : MeasurableSpace α)
    (hf : Integrable f μ) (h : f ≤ᵐ[μ] 0) :
    μ[f|m] ≤ᵐ[μ] 0 := by
  sorry

lemma condExp_ge_of_nonneg (m : MeasurableSpace α)
    (hf : Integrable f μ) (h : 0 ≤ᵐ[μ] f) :
    0 ≤ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_eq_of_nonneg_of_nonpos (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ)
    (h1 : μ[f|m] ≤ᵐ[μ] μ[g|m]) (h2 : μ[g|m] ≤ᵐ[μ] μ[f|m]) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_sup_eq_condExp (m₁ m₂ : MeasurableSpace α)
    (h : m₁ ≤ m₂) :
    μ[f|m₂] =ᵐ[μ] μ[μ[f|m₂]|m₂] := by
  sorry

lemma condExp_ae_eq_of_integrand_ae_eq (m : MeasurableSpace α)
    {f g : α → E} (h : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_ae_eq_bot_iff_const (f : α → E) [IsProbabilityMeasure μ] :
    μ[f|⊥] =ᵐ[μ] fun _ => ∫ x, f x ∂μ := by
  sorry

lemma condExp_eq_condExp_of_le (m₁ m₂ : MeasurableSpace α)
    (h : m₁ ≤ m₂) (hf : Integrable f μ) :
    μ[μ[f|m₂]|m₁] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_measurable_set_eq (m : MeasurableSpace α)
    (hf : Integrable f μ) (hs : MeasurableSet[m] s) :
    ∫ x in s, μ[f|m] x ∂μ = ∫ x in s, f x ∂μ := by
  sorry

lemma condExp_le_integrable (m : MeasurableSpace α)
    (hf : Integrable f μ) :
    ∫ x, ‖μ[f|m] x‖ ∂μ ≤ ∫ x, ‖f x‖ ∂μ := by
  sorry

lemma condExp_bound (m : MeasurableSpace α)
    (hf : Integrable f μ) (C : ℝ)
    (hC : ‖f x‖ ≤ C) :
    ‖μ[f|m] x‖ ≤ C := by
  sorry

lemma condExp_comp_ae_eq (m : MeasurableSpace α)
    {β' : Type*} [NormedAddCommGroup β'] [NormedSpace ℝ β']
    (T : E →L[ℝ] β') (hf : Integrable f μ) :
    μ[T ∘ f|m] =ᵐ[μ] fun x => T (μ[f|m] x) := by
  sorry

lemma condExp_iterate (m : MeasurableSpace α) (n : ℕ)
    (hf : Integrable f μ) :
    Nat.iterate (fun g => μ[g|m]) n f =ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_eq_bot_iff_integral_eq (hf : Integrable f μ) :
    μ[f|⊥] = fun _ => ∫ x, f x ∂μ := by
  sorry

lemma condExp_bot_integrable (hf : Integrable f μ) :
    Integrable (μ[f|⊥]) μ := by
  sorry

lemma condExp_bot_integrable_iff (hf : Integrable f μ) :
    Integrable f μ ↔ Integrable (μ[f|⊥]) μ := by
  sorry

lemma condExp_eq_zero_iff_integral_zero (m : MeasurableSpace α)
    (hf : Integrable f μ) :
    μ[f|m] =ᵐ[μ] 0 ↔ ∀ s, MeasurableSet[m] s → μ s < ∞ → ∫ x in s, f x ∂μ = 0 := by
  sorry

lemma condExp_eq_const_iff (m : MeasurableSpace α) (c : E)
    (hf : Integrable f μ) :
    μ[f|m] =ᵐ[μ] fun _ => c ↔
      (Integrable f μ ∧
        ∀ s, MeasurableSet[m] s → μ s < ∞ → ∫ x in s, f x ∂μ = μ s.toReal • c) := by
  sorry

lemma condExp_comp_condExp (m₁ m₂ : MeasurableSpace α)
    (hf : Integrable f μ) (h : m₁ ≤ m₂) :
    μ[μ[f|m₂]|m₁] =ᵐ[μ] μ[f|m₁] := by
  sorry

lemma condExp_eq_self_of_measurable_space_top :
    μ[f|⊤] =ᵐ[μ] f := by
  sorry

lemma condExp_top (f : α → E) :
    μ[f|⊤] =ᵐ[μ] f := by
  sorry

lemma condExp_le_condExp_of_le (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ)
    (h : f ≤ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_eq_condExp_of_ae_eq (m : MeasurableSpace α)
    (h : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_mono_measurableSpace {m₁ m₂ : MeasurableSpace α}
    (h : m₁ ≤ m₂) :
    μ[f|m₂] =ᵐ[μ] μ[μ[f|m₂]|m₁] := by
  sorry

lemma condExp_id (m : MeasurableSpace α) [NormedSpace ℝ α] [CompleteSpace α]
    (hf : Integrable (fun x : α => x) μ) :
    μ[(fun x : α => x)|m] =ᵐ[μ] μ[(fun x : α => x)|m] := by
  sorry

lemma condExp_subtype (m : MeasurableSpace α) (s : Set α)
    (f : s → E) (μs : Measure s) :
    μs[f|m.comap Subtype.val] =
      fun x => μ[(fun y => f ⟨y, ?_⟩)|m] x := by
  sorry

lemma condExp_add_ae (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ) :
    μ[f + g|m] =ᵐ[μ] μ[f|m] + μ[g|m] := by
  sorry

lemma condExp_sub_ae (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ) :
    μ[f - g|m] =ᵐ[μ] μ[f|m] - μ[g|m] := by
  sorry

lemma condExp_smul_ae [NormedSpace 𝕜 E] (m : MeasurableSpace α)
    (c : 𝕜) (f : α → E) :
    μ[c • f|m] =ᵐ[μ] c • μ[f|m] := by
  sorry

lemma condExp_neg_ae (m : MeasurableSpace α) (f : α → E) :
    μ[-f|m] =ᵐ[μ] -μ[f|m] := by
  sorry

lemma condExp_const_smul [NormedSpace 𝕜 E]
    (m : MeasurableSpace α) (c : 𝕜) (f : α → E) :
    μ[(fun x => c • f x)|m] =ᵐ[μ] fun x => c • μ[f|m] x := by
  sorry

lemma condExp_indicator_const (m : MeasurableSpace α) (c : E)
    (hs : MeasurableSet s) :
    μ[s.indicator (fun _ => c)|m] =ᵐ[μ] s.indicator (fun _ => c) := by
  sorry

lemma condExp_indicator_const_mul [NormedRing E]
    (m : MeasurableSpace α) (c : E) (hs : MeasurableSet s) :
    μ[s.indicator (fun x => c * f x)|m] =
     ᵐ[μ] s.indicator (fun x => c * μ[f|m] x) := by
  sorry

lemma condExp_indicator_sub (m : MeasurableSpace α)
    (hf : Integrable f μ) (hs : MeasurableSet s) :
    μ[s.indicator f|m] - μ[f|m] =ᵐ[μ]
      μ[(fun x => s.indicator f x - f x)|m] := by
  sorry

lemma condExp_bind {β : Type*} [MeasurableSpace β] (mβ : MeasurableSpace β)
    (ν : Measure β) (g : β → α → E) :
    (μ.bind ν)[fun x => ∫ y, g y x ∂ν|mβ] =
      fun x => ∫ y, μ[g y|mβ] x ∂ν := by
  sorry

lemma condExp_map {β : Type*} [MeasurableSpace β] (mβ : MeasurableSpace β)
    (T : α → β) (hT : Measurable T) :
    (μ.map T)[fun y => f (Classical.choose ?_)|mβ] =
      fun y => μ[f|mβ.comap T] (Classical.choose ?_) := by
  sorry

lemma condExp_ae_eq_of_integral_eq_restrict (m : MeasurableSpace α)
    (hf : Integrable f μ) (hg : Integrable g μ)
    (h : ∀ t, MeasurableSet[m] t → ∫ x in t, f x ∂μ = ∫ x in t, g x ∂μ) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry

lemma condExp_ae_eq_condExp_of_nonempty (m : MeasurableSpace α)
    (f : α → E) [hμ : NeZero μ] :
    μ[f|m] =ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_ae_eq_condExp_restrict (m : MeasurableSpace α)
    (s : Set α) :
    (μ.restrict s)[f|m] =ᵐ[μ.restrict s] μ[f|m] := by
  sorry

lemma condExp_integrable_iff (m : MeasurableSpace α) :
    Integrable (μ[f|m]) μ ↔ Integrable f μ ∨ ¬Σ m₀, m ≤ m₀ ∧ SigmaFinite (μ.trim ‹_›) := by
  sorry

lemma condExp_ae_eq_zero_of_integral_zero (m : MeasurableSpace α)
    (hf : Integrable f μ)
    (h : ∀ s, MeasurableSet[m] s → μ s < ∞ → ∫ x in s, f x ∂μ = 0) :
    μ[f|m] =ᵐ[μ] 0 := by
  sorry

lemma condExp_indicator_le_condExp (m : MeasurableSpace α)
    (hf : Integrable f μ) (hs : MeasurableSet s) :
    μ[s.indicator f|m] ≤ᵐ[μ] μ[f|m] := by
  sorry

lemma condExp_indicator_ge_condExp (m : MeasurableSpace α)
    (hf : Integrable f μ) (hs : MeasurableSet s)
    (hmon : 0 ≤ᵐ[μ] f) :
    μ[f|m] ≤ᵐ[μ] μ[s.indicator f|m] := by
  sorry

lemma condExp_eq_condExp_of_sigmaFinite (m : MeasurableSpace α)
    (hf : Integrable f μ) [SigmaFinite μ] :
    μ[f|m] =ᵐ[μ] μ[f|m] := by
  sorry
