import Mathlib

lemma Lp.coeFn_injective {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] :
    Function.Injective (fun f : MeasureTheory.Lp E p μ => (f : α → E)) := by
  sorry

lemma Lp.coeFn_inj_iff_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ f =ᵐ[μ] g := by
  sorry

lemma Lp.ext_ae_eq_iff {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ (f : α → E) =ᵐ[μ] g := by
  sorry

lemma Lp.aestronglyMeasurable_coe {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] (f : MeasureTheory.Lp E p μ) :
    AEStronglyMeasurable (f : α → E) μ := by
  sorry

lemma Lp.ae_eq_of_sub_eq_zero {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ}
    (h : f - g = 0) : f =ᵐ[μ] g := by
  sorry

lemma Lp.sub_eq_zero_of_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ}
    (h : f =ᵐ[μ] g) : f - g = 0 := by
  sorry

lemma Lp.eq_iff_ae_eq_zero_sub {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f g : MeasureTheory.Lp E p μ} :
    f = g ↔ f - g = 0 := by
  sorry

lemma Lp.smul_mem {α 𝕜 E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    [MeasureTheory.IsBoundedSMul 𝕜 E] (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    c • (f : α →ₘ[μ] E) ∈ MeasureTheory.Lp E p μ := by
  sorry

lemma Lp.smul {α 𝕜 E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞} {μ : Measure α}
    [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    [MeasureTheory.IsBoundedSMul 𝕜 E] (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    (c • f : MeasureTheory.Lp E p μ) =
      ⟨c • (f : α →ₘ[μ] E), Lp.smul_mem (μ := μ) c f⟩ := by
  sorry

lemma Lp.compMeasurePreserving_id {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μ) (μb := μ)
      id (MeasurePreserving.id μ) f = f := by
  sorry

lemma Lp.compMeasurePreserving_comp {α β γ E : Type*}
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β} {μγ : Measure γ}
    [NormedAddCommGroup E] (f : β → γ) (g : α → β)
    (hf : MeasurePreserving f μβ μγ) (hg : MeasurePreserving g μα μβ)
    (u : MeasureTheory.Lp E p μγ) :
    MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μγ)
      (f ∘ g) (hf.comp hg) u =
      MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μβ)
        g hg
        (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μβ) (μb := μγ)
          f hf u) := by
  sorry

lemma Lp.compMeasurePreserving_isometry_on [NormedAddCommGroup E]
    {α β : Type*} {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) [Fact (1 ≤ p)] :
    Isometry (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) f hf) := by
  sorry

lemma Lp.compMeasurePreserving_surjective_of_isomorphism
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    (hbij : Function.Bijective f) :
    Function.Surjective
      (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) f hf) := by
  sorry

lemma Lp.compMeasurePreserving_injective
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) :
    Function.Injective
      (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) f hf) := by
  sorry

lemma Lp.compMeasurePreserving_isometry
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) [Fact (1 ≤ p)] :
    Isometry (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) f hf) := by
  sorry

lemma Lp.compMeasurePreservingₗ_isometry
    {α β E 𝕜 : Type*} [NormedAddCommGroup E] [NormedRing 𝕜] [Module 𝕜 E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) [Fact (1 ≤ p)] :
    Isometry (MeasureTheory.Lp.compMeasurePreservingₗ (α := α) (β := β)
      (μ := μα) (μb := μβ) (𝕜 := 𝕜) (E := E) (p := p) f hf) := by
  sorry

lemma Lp.compMeasurePreservingL_norm_eq
    {α β E 𝕜 𝕜' : Type*} [NormedAddCommGroup E] [NormedField 𝕜]
    [NormedField 𝕜'] [NormedSpace 𝕜 E] [NormedSpace 𝕜' E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) [Fact (1 ≤ p)] :
    ‖MeasureTheory.Lp.compMeasurePreservingₗ (α := α) (β := β)
      (μ := μα) (μb := μβ) (𝕜 := 𝕜) (E := E) (p := p) f hf‖ = 1 := by
  sorry

lemma Lp.compMeasurePreservingL_isometry
    {α β E 𝕜 : Type*} [NormedAddCommGroup E] [NormedField 𝕜] [NormedSpace 𝕜 E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ) [Fact (1 ≤ p)] :
    Isometry (MeasureTheory.Lp.compMeasurePreservingₗᵢ (α := α) (β := β)
      (μ := μα) (μb := μβ) (𝕜 := 𝕜) (E := E) (p := p) f hf) := by
  sorry

lemma MemLp.toLp_comp {α β E : Type*} {mα : MeasurableSpace α} {p : ℝ≥0∞}
    {μα : Measure α} [NormedAddCommGroup E]
    {f : α → β} {g : β → E} (hg : MeasureTheory.MemLp g p (Measure.map f μα))
    (h : MeasurePreserving f μα (Measure.map f μα)) :
    (hg.toLp g).compMeasurePreserving f h =
      (hg.comp_measurePreserving h).toLp _ := by
  sorry

lemma MemLp.toLp_subtype_mk {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] {f : α → E}
    (hf : MeasureTheory.MemLp f p μ) :
    hf.toLp f = ⟨MeasureTheory.AEEqFun.mk f hf.1, hf.eLpNorm_mk_lt_top⟩ := by
  sorry

lemma MemLp.toLp_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ) (hg : MeasureTheory.MemLp g p μ)
    (hfg : f =ᵐ[μ] g) :
    (hf.toLp f : α → E) =ᵐ[μ] hg.toLp g := by
  sorry

lemma MemLp.toLp_add_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ) (hg : MeasureTheory.MemLp g p μ) :
    (hf.add hg).toLp (f + g) =ᵐ[μ] hf.toLp f + hg.toLp g := by
  sorry

lemma MemLp.toLp_sub_ae_eq {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ) (hg : MeasureTheory.MemLp g p μ) :
    (hf.sub hg).toLp (f - g) =ᵐ[μ] hf.toLp f - hg.toLp g := by
  sorry

lemma Lp.eLpNorm_coeFn {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.eLpNorm (f : α → E) p μ = MeasureTheory.eLpNorm f p μ := by
  sorry

lemma Lp.eLpNorm_smul_le {α 𝕜 E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.eLpNorm (fun x => c • f x) p μ
      ≤ ‖c‖ₑ * MeasureTheory.eLpNorm f p μ := by
  sorry

lemma Lp.eLpNorm_smul (α 𝕜 E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    [MeasureTheory.IsBoundedSMul 𝕜 E] (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.eLpNorm (c • f) p μ ≤ ‖c‖ₑ * MeasureTheory.eLpNorm f p μ := by
  sorry

lemma Lp.norm_coeFn_le_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    ∀ᵐ x ∂μ, ‖f x‖ ≤ MeasureTheory.enorm f := by
  sorry

lemma Lp.memLp_norm_coe {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => ‖f x‖) p μ := by
  sorry

lemma Lp.memLp_enorm_coe {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] [ContinuousENorm E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => ‖f x‖ₑ) p μ := by
  sorry

lemma Lp.memLp_indicator (α E : Type*) {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : α → E)
    (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (s.indicator f) p μ := by
  sorry

lemma Lp.indicator_mem (α E : Type*) {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (s.indicator (f : α → E)) p μ := by
  sorry

lemma Lp.indicator (α E : Type*) {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.Lp E p μ :=
  by
  sorry

lemma Lp.norm_indicator_le (α E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    ‖(Lp.indicator (α := α) (E := E) (p := p) (μ := μ) hs f)‖ ≤ ‖f‖ := by
  sorry

lemma Lp.memLp_restrict_of_subset {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] {s t : Set α}
    (hst : s ⊆ t) (f : α → E) (hf : MeasureTheory.MemLp f p (μ.restrict t)) :
    MeasureTheory.MemLp f p (μ.restrict s) := by
  sorry

lemma Lp.restrict_mem {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    (MeasureTheory.MemLp.restrict (μ := μ) (s := s)
      (MeasureTheory.Lp.memLp f)).toLp _ = f := by
  sorry

lemma Lp.norm_restrict_le {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    ‖(MeasureTheory.MemLp.restrict (μ := μ) (s := s)
        (MeasureTheory.Lp.memLp f)).toLp _‖ ≤ ‖f‖ := by
  sorry

lemma Lp.memLp_add_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ)
    (hg : MeasureTheory.MemLp g p μ) :
    MeasureTheory.MemLp (fun x => f x + g x) p μ := by
  sorry

lemma Lp.memLp_sub_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f g : α → E} (hf : MeasureTheory.MemLp f p μ)
    (hg : MeasureTheory.MemLp g p μ) :
    MeasureTheory.MemLp (fun x => f x - g x) p μ := by
  sorry

lemma Lp.memLp_neg_ae {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f : α → E} (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (fun x => -f x) p μ := by
  sorry

lemma Lp.aestronglyMeasurable_sub {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] (f g : MeasureTheory.Lp E p μ) :
    AEStronglyMeasurable (fun x => f x - g x) μ := by
  sorry

lemma Lp.aestronglyMeasurable_add {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] (f g : MeasureTheory.Lp E p μ) :
    AEStronglyMeasurable (fun x => f x + g x) μ := by
  sorry

lemma Lp.memLp_compContinuous {α E F : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] [NormedAddCommGroup F]
    {g : E → F} (hg : Continuous g) (g0 : g 0 = 0)
    {f : α → E} (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μ := by
  sorry

lemma Lp.compContinuous_memLp {α E F : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] [NormedAddCommGroup F]
    {g : E → F} (hg : Continuous g) (g0 : g 0 = 0)
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μ := by
  sorry

lemma Lp.compContinuous {α E F : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] [NormedAddCommGroup F]
    [Fact (1 ≤ p)]
    {g : E → F} (hg : LipschitzWith 1 g) (g0 : g 0 = 0) :
    Continuous fun f : MeasureTheory.Lp E p μ =>
      MeasureTheory.LipschitzWith.compLp (E := E) (F := F) (p := p) (μ := μ) hg g0 f := by
  sorry

lemma Lp.posPart_le {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, MeasureTheory.Lp.posPart f x ≤ f x := by
  sorry

lemma Lp.posPart_nonneg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, 0 ≤ MeasureTheory.Lp.posPart f x := by
  sorry

lemma Lp.negPart_nonneg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, 0 ≤ MeasureTheory.Lp.negPart f x := by
  sorry

lemma Lp.negPart_le_abs {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, MeasureTheory.Lp.negPart f x ≤ |f x| := by
  sorry

lemma Lp.posPart_le_abs {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, MeasureTheory.Lp.posPart f x ≤ |f x| := by
  sorry

lemma Lp.posPart_sub_negPart_ae_eq {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f - MeasureTheory.Lp.negPart f =ᵐ[μ] f := by
  sorry

lemma Lp.abs_eq_pos_add_negPart_ae {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    (fun x => |f x|) =ᵐ[μ]
      fun x => MeasureTheory.Lp.posPart f x + MeasureTheory.Lp.negPart f x := by
  sorry

lemma Lp.norm_posPart_le_norm {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.posPart f‖ ≤ ‖f‖ := by
  sorry

lemma Lp.norm_negPart_le_norm {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.negPart f‖ ≤ ‖f‖ := by
  sorry

lemma Lp.posPart_add_negPart_ae_eq_abs {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f + MeasureTheory.Lp.negPart f =ᵐ[μ]
      fun x => |f x| := by
  sorry

lemma Lp.posPart_ae_eq_max {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f =ᵐ[μ] fun x => max (f x) 0 := by
  sorry

lemma Lp.negPart_ae_eq_max_neg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.negPart f =ᵐ[μ] fun x => max (-f x) 0 := by
  sorry

lemma Lp.negPart_eq_posPart_neg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.negPart f = MeasureTheory.Lp.posPart (-f) := by
  sorry

lemma Lp.posPart_neg {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart (-f) = MeasureTheory.Lp.negPart f := by
  sorry

lemma Lp.negPart_neg {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.negPart (-f) = MeasureTheory.Lp.posPart f := by
  sorry

lemma Lp.norm_posPart_add_norm_negPart_le
    {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.posPart f‖ + ‖MeasureTheory.Lp.negPart f‖ ≤ 2 * ‖f‖ := by
  sorry

lemma Lp.norm_posPart_le_norm_abs
    {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.posPart f‖ ≤ ‖(fun x => |f x| : α → ℝ)‖ := by
  sorry

lemma Lp.norm_negPart_le_norm_abs
    {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.negPart f‖ ≤ ‖(fun x => |f x| : α → ℝ)‖ := by
  sorry

lemma Lp.posPart_nonneg_ae {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    0 ≤ᵐ[μ] fun x => MeasureTheory.Lp.posPart f x := by
  sorry

lemma Lp.negPart_nonneg_ae {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    0 ≤ᵐ[μ] fun x => MeasureTheory.Lp.negPart f x := by
  sorry

lemma Lp.posPart_sub_negPart {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α}
    (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f - MeasureTheory.Lp.negPart f = f := by
  sorry

lemma Lp.edist_eq_eLpNorm_sub {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] (f g : MeasureTheory.Lp E p μ) :
    edist f g = MeasureTheory.eLpNorm (fun x => f x - g x) p μ := by
  sorry

lemma Lp.edist_smul {α 𝕜 E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    (c : 𝕜) (f g : MeasureTheory.Lp E p μ) :
    edist (c • f) (c • g) ≤ ‖c‖ₑ * edist f g := by
  sorry

lemma Lp.eLpNorm_le_of_ae_le {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f g : MeasureTheory.Lp E p μ}
    (h : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ) :
    MeasureTheory.eLpNorm f p μ ≤ MeasureTheory.eLpNorm g p μ := by
  sorry

lemma Lp.norm_le_of_ae_le'
    {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)]
    {μ : Measure α} [NormedAddCommGroup E]
    {f g : MeasureTheory.Lp E p μ}
    (h : ∀ᵐ x ∂μ, ‖f x‖ ≤ ‖g x‖) :
    ‖f‖ ≤ ‖g‖ := by
  sorry

lemma Lp.norm_le_ae_norm {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α}
    [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    ‖f‖ ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

lemma Lp.memLp_iff_norm {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] {f : α → E} :
    MeasureTheory.MemLp f p μ ↔
      MeasureTheory.eLpNorm f p μ < ∞ := by
  sorry

lemma Lp.memLp_coe (α E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (f : α → E) p μ := by
  sorry

lemma Lp.integral_zero_of_norm_zero
    {α E : Type*} {m : MeasurableSpace α} [NormedAddCommGroup E]
    [NormedSpace ℝ E] {p : ℝ≥0∞} {μ : Measure α}
    (f : MeasureTheory.Lp E p μ)
    (hf : ‖f‖ = 0) :
    ∫ x, f x ∂μ = 0 := by
  sorry

lemma Lp.integrable_of_memLp_one
    {α E : Type*} {m : MeasurableSpace α}
    {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E 1 μ) :
    Integrable f μ := by
  sorry

lemma Lp.integrable_of_memLp_exponent_one
    {α E : Type*} {m : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] {p : ℝ≥0∞} (hp : p = 1)
    (f : MeasureTheory.Lp E p μ) : Integrable f μ := by
  sorry

lemma Lp.memLp_compMeasurePreserving_coeFn
    {α β E : Type*} [NormedAddCommGroup E] {mα : MeasurableSpace α}
    {mβ : MeasurableSpace β} {p : ℝ≥0∞}
    {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    (g : MeasureTheory.Lp E p μβ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μα := by
  sorry

lemma Lp.compMeasurePreserving_compLp
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    {F : Type*} [NormedAddCommGroup F]
    {g : E → F} (hg : LipschitzWith 1 g) (g0 : g 0 = 0)
    (u : MeasureTheory.Lp E p μβ) :
    MeasureTheory.LipschitzWith.compLp (E := E) (F := F) (p := p) (μ := μα) hg g0
      (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μβ) f hf u) =
    MeasureTheory.Lp.compMeasurePreserving (E := F) (p := p) (μ := μα) (μb := μβ) f hf
      (MeasureTheory.LipschitzWith.compLp (E := E) (F := F) (p := p) (μ := μβ) hg g0 u) := by
  sorry

lemma Lp.compLpL_compLpL {α E F G 𝕜 𝕜' σ τ : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G]
    [NormedField 𝕜] [NormedField 𝕜'] [NormedField σ] [NormedField τ]
    [NormedSpace 𝕜 E] [NormedSpace 𝕜' F] [NormedSpace σ G] [NormedSpace τ G]
    {p : ℝ≥0∞} {μ : Measure α}
    [RingHomIsometric σ] [RingHomIsometric τ]
    (L₁ : E →SL[σ] F) (L₂ : F →SL[τ] G) :
    (L₂.compLpL (μ := μ) (p := p)).comp (L₁.compLpL (μ := μ) (p := p)) =
      (L₂.comp L₁).compLpL (μ := μ) (p := p) := by
  sorry

lemma Lp.compLpL_id {α E 𝕜 σ : Type*} [NormedAddCommGroup E]
    [NormedField 𝕜] [NormedField σ] [NormedSpace 𝕜 E] [NormedSpace σ E]
    [RingHomIsometric σ] {p : ℝ≥0∞} {μ : Measure α} :
    (ContinuousLinearMap.id σ E).compLpL (μ := μ) (p := p) =
      ContinuousLinearMap.id σ _ := by
  sorry

lemma Lp.compLpL_isometry {α E F 𝕜 𝕜' σ : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedField 𝕜] [NormedField 𝕜']
    [NormedSpace 𝕜 E] [NormedSpace 𝕜' F]
    [RingHomIsometric σ] {p : ℝ≥0∞} {μ : Measure α}
    [Fact (1 ≤ p)] (L : E →SL[σ] F) :
    ‖L.compLpL (μ := μ) (p := p)‖ = ‖L‖ := by
  sorry

lemma Lp.star_mem {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    MeasureTheory.Lp.star f =
      ⟨star (f : α →ₘ[μ] R), by
        simpa [MeasureTheory.Lp.mem_Lp_iff_eLpNorm_lt_top] using
          MeasureTheory.Lp.eLpNorm_lt_top f⟩ := by
  sorry

lemma Lp.eLpNorm_star_eq {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    MeasureTheory.eLpNorm (MeasureTheory.Lp.star f) p μ =
      MeasureTheory.eLpNorm f p μ := by
  sorry

lemma Lp.norm_star {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    ‖MeasureTheory.Lp.star f‖ = ‖f‖ := by
  sorry

lemma Lp.star_isometry {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R] :
    Isometry (MeasureTheory.Lp.star : MeasureTheory.Lp R p μ → MeasureTheory.Lp R p μ) := by
  sorry

lemma Lp.star_involutive' {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup R] [StarAddMonoid R] [NormedStarGroup R] :
    Function.Involutive (MeasureTheory.Lp.star : MeasureTheory.Lp R p μ → _) := by
  sorry
