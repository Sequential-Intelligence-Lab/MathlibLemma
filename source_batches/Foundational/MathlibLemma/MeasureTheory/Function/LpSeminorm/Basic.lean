import Mathlib

lemma eLpNorm'_mono_exponent {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} {q₁ q₂ : ℝ}
    (hq₁ : 0 ≤ q₁) (hq₂ : q₁ ≤ q₂) :
    eLpNorm' f q₁ μ ≤ eLpNorm' f q₂ μ := by
  sorry

lemma eLpNorm'_strict_mono_exponent {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} {q₁ q₂ : ℝ}
    (hq₁ : 0 < q₁) (hq₂ : q₁ < q₂) :
    eLpNorm' f q₁ μ < eLpNorm' f q₂ μ ∨ eLpNorm' f q₂ μ = ∞ := by
  sorry

lemma eLpNorm'_mono_exponent_on {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} {q₁ q₂ : ℝ}
    (hq₁ : 0 ≤ q₁) (hq₂ : q₁ ≤ q₂) (A : Set α) :
    eLpNorm' (fun x => if x ∈ A then f x else 0) q₁ μ
      ≤ eLpNorm' (fun x => if x ∈ A then f x else 0) q₂ μ := by
  sorry

lemma eLpNorm'_scale_exponent {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} (q : ℝ) (a : ℝ) :
    eLpNorm' f (a * q) μ = eLpNorm' (fun x => ‖f x‖ ^ a) q μ := by
  sorry

lemma eLpNorm'_const_mul_measure {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f : α → E} (c : ℝ≥0∞) (q : ℝ) :
    eLpNorm' f q (c • μ) = c ^ (1 / q) * eLpNorm' f q μ := by
  sorry

lemma eLpNorm'_map_mul {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ENormedAddMonoid E] {μ : Measure α} {f : β → E} {g : α → β} {q : ℝ}
    (hg : AEMeasurable g μ) :
    eLpNorm' (f ∘ g) q μ ≤ eLpNorm' f q (Measure.map g μ) := by
  sorry

lemma eLpNorm'_map_mul_eq {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ENormedAddMonoid E] {μ : Measure α} {ν : Measure β}
    {f : β → E} {g : α → β} {q : ℝ}
    (hg : MeasurePreserving g μ ν) :
    eLpNorm' (f ∘ g) q μ = eLpNorm' f q ν := by
  sorry

lemma eLpNorm'_eq_of_eq_on {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f g : α → E} {q : ℝ} {s : Set α}
    (hset : μ sᶜ = 0) (hfg : ∀ x ∈ s, f x = g x) :
    eLpNorm' f q μ = eLpNorm' g q μ := by
  sorry

lemma eLpNormEssSup_eq_of_eq_on {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f g : α → E} {s : Set α}
    (hset : μ sᶜ = 0) (hfg : ∀ x ∈ s, f x = g x) :
    eLpNormEssSup f μ = eLpNormEssSup g μ := by
  sorry

lemma eLpNorm_eq_of_eq_on {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {f g : α → E} {p : ℝ≥0∞} {s : Set α}
    (hset : μ sᶜ = 0) (hfg : ∀ x ∈ s, f x = g x) :
    eLpNorm f p μ = eLpNorm g p μ := by
  sorry

lemma eLpNormEssSup_indicator_eq_of_null_compl {α E}
    [MeasurableSpace α] [ENorm E] {μ : Measure α}
    {f : α → E} {s : Set α} (hμ : μ sᶜ = 0) :
    eLpNormEssSup (s.indicator f) μ = eLpNormEssSup f μ := by
  sorry

lemma eLpNorm_indicator_eq_of_null_compl {α E}
    [MeasurableSpace α] [ContinuousENorm E] {μ : Measure α}
    {f : α → E} {s : Set α} {p : ℝ≥0∞} (hμ : μ sᶜ = 0) :
    eLpNorm (s.indicator f) p μ = eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_union {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNormEssSup (fun x => if x ∈ s ∪ t then f x else 0) μ
      ≤ max (eLpNormEssSup (fun x => if x ∈ s then f x else 0) μ)
             (eLpNormEssSup (fun x => if x ∈ t then f x else 0) μ) := by
  sorry

lemma eLpNormEssSup_sup {α E} [MeasurableSpace α] [ENormedAddMonoid E] [OrderBot E]
    {μ : Measure α} {f g : α → E} :
    eLpNormEssSup (fun x => sup (f x) (g x)) μ
      ≤ max (eLpNormEssSup f μ) (eLpNormEssSup g μ) := by
  sorry

lemma eLpNormEssSup_inf {α E} [MeasurableSpace α] [ENormedAddMonoid E] [OrderBot E]
    {μ : Measure α} {f g : α → E} :
    eLpNormEssSup (fun x => inf (f x) (g x)) μ
      ≤ max (eLpNormEssSup f μ) (eLpNormEssSup g μ) := by
  sorry

lemma eLpNormEssSup_comp_mono {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ENorm E] {μ : Measure α} {ν : Measure β} {f : β → E} {g : α → β}
    (hg : AEMeasurable g μ) (hmono : ∀ᵐ x ∂μ, True) :
    eLpNormEssSup (f ∘ g) μ ≤ eLpNormEssSup f (Measure.map g μ) := by
  sorry

lemma eLpNorm'_sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f : ι → α → E} {q : ℝ} :
    eLpNorm' (fun x => ∑ i, f i x) q μ
      ≤ ∑ i, eLpNorm' (f i) q μ := by
  sorry

lemma eLpNorm_sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {f : ι → α → E} {p : ℝ≥0∞} :
    eLpNorm (fun x => ∑ i, f i x) p μ
      ≤ ∑ i, eLpNorm (f i) p μ := by
  sorry

lemma eLpNormEssSup_sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : ι → α → E} :
    eLpNormEssSup (fun x => ∑ i, f i x) μ
      ≤ ∑ i, eLpNormEssSup (f i) μ := by
  sorry

lemma MemLp.sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : ι → α → E}
    (hf : ∀ i, MemLp (f i) p μ) :
    MemLp (fun x => ∑ i, f i x) p μ := by
  sorry

lemma eLpNorm_add_le_max_two {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (f + g) p μ ≤ 2 * max (eLpNorm f p μ) (eLpNorm g p μ) := by
  sorry

lemma eLpNorm_add_le_add {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g h : α → E} :
    eLpNorm (f + g) p μ ≤ eLpNorm (f + h) p μ + eLpNorm (h + g) p μ := by
  sorry

lemma eLpNorm_le_add_of_nonneg {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : 0 ≤ eLpNorm f p μ) :
    eLpNorm f p μ ≤ eLpNorm (f + g) p μ + eLpNorm g p μ := by
  sorry

lemma eLpNorm_pos_iff {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    0 < eLpNorm f p μ ↔ (μ {x | f x ≠ 0} ≠ 0 ∧ p ≠ 0) := by
  sorry

lemma eLpNormEssSup_pos_iff {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} :
    0 < eLpNormEssSup f μ ↔ μ {x | f x ≠ 0} ≠ 0 := by
  sorry

lemma eLpNorm_pos_iff_ne_zero {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {p : ℝ≥0∞} (hp : p ≠ 0) {f : α → E} :
    0 < eLpNorm f p μ ↔ f ≠ (fun _ => 0) := by
  sorry

lemma MemLp.norm_ae_bound_of_finite {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞} {f : α → E} (hf : MemLp f p μ) :
    ∃ C, (0 ≤ C) ∧ ∀ᵐ x ∂μ, ‖f x‖ ≤ C := by
  sorry

lemma MemLp.enorm_ae_bound_of_finite {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞} {f : α → E} (hf : MemLp f p μ) :
    ∃ C : ℝ≥0∞, C < ∞ ∧ ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C := by
  sorry

lemma MemLp.sub {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => f x - g x) p μ := by
  sorry

lemma eLpNorm_sub_le {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (f - g) p μ ≤ eLpNorm f p μ + eLpNorm g p μ := by
  sorry

lemma eLpNorm_triangle {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (f + g) p μ ≤ eLpNorm f p μ + eLpNorm g p μ := by
  sorry

lemma eLpNorm_sub_self {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    eLpNorm (fun x => f x - f x) p μ = 0 := by
  sorry

lemma eLpNorm_add_self_le_two {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    eLpNorm (fun x => f x + f x) p μ ≤ 2 * eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_zero_iff_support_null {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} :
    eLpNormEssSup f μ = 0 ↔ μ (Function.support f) = 0 := by
  sorry

lemma eLpNorm_zero_iff_support_null {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {f : α → E} {p : ℝ≥0∞}
    (hp : p ≠ 0) (hfm : AEStronglyMeasurable f μ) :
    eLpNorm f p μ = 0 ↔ μ (Function.support f) = 0 := by
  sorry

lemma eLpNorm_restrict_univ {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    eLpNorm f p (μ.restrict Set.univ) = eLpNorm f p μ := by
  sorry

lemma MemLp.restrict_univ {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    MemLp f p (μ.restrict Set.univ) ↔ MemLp f p μ := by
  sorry

lemma eLpNorm_restrict_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) :
    eLpNorm f p (μ.restrict s) ≤ eLpNorm f p (μ.restrict t) := by
  sorry

lemma memLp_restrict_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) (hf : MemLp f p (μ.restrict t)) :
    MemLp f p (μ.restrict s) := by
  sorry

lemma eLpNormEssSup_restrict_subset {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) :
    eLpNormEssSup f (μ.restrict s) ≤ eLpNormEssSup f (μ.restrict t) := by
  sorry

lemma eLpNorm_mono_measure_strict {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ ν : Measure α} {p : ℝ≥0∞} {f : α → E}
    (hμν : ν ≪ μ) (hpos : ∀ᵐ x ∂μ, 0 < ‖f x‖ₑ) :
    eLpNorm f p ν ≤ eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_sunion {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNormEssSup (fun x => (s ∪ t).indicator f x) μ
      ≤ max (eLpNormEssSup (s.indicator f) μ) (eLpNormEssSup (t.indicator f) μ) := by
  sorry

lemma eLpNorm_sunion {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNorm ((s ∪ t).indicator f) p μ
      ≤ eLpNorm (s.indicator f) p μ + eLpNorm (t.indicator f) p μ := by
  sorry

lemma eLpNormEssSup_inter {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNormEssSup ((s ∩ t).indicator f) μ ≤ eLpNormEssSup (s.indicator f) μ := by
  sorry

lemma eLpNorm_inter {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNorm ((s ∩ t).indicator f) p μ ≤ eLpNorm (s.indicator f) p μ := by
  sorry

lemma eLpNormEssSup_ae_eq_of_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f g : α → E}
    (hfg : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ)
    (hgf : ∀ᵐ x ∂μ, ‖g x‖ₑ ≤ ‖f x‖ₑ) :
    eLpNormEssSup f μ = eLpNormEssSup g μ := by
  sorry

lemma eLpNorm_ae_eq_of_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hfg : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ)
    (hgf : ∀ᵐ x ∂μ, ‖g x‖ₑ ≤ ‖f x‖ₑ) :
    eLpNorm f p μ = eLpNorm g p μ := by
  sorry

lemma eLpNormEssSup_le_ae_sup {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {C : ℝ≥0∞}
    (hC : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C) :
    eLpNormEssSup f μ ≤ C := by
  sorry

lemma eLpNorm_le_ae_sup {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {C : ℝ≥0∞}
    (hC : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C) :
    eLpNorm f p μ ≤ C * μ Set.univ ^ p.toReal⁻¹ := by
  sorry

lemma MemLp.ae_bound_indicator {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E}
    (hf : MemLp f p μ) {s : Set α} (hs : MeasurableSet s) :
    MemLp (s.indicator f) p μ := by
  sorry

lemma eLpNormEssSup_map {α β E} [MeasurableSpace α] [MeasurableSpace β] [ENorm E]
    {μ : Measure α} {f : β → E} {g : α → β}
    (hg : AEMeasurable g μ) :
    eLpNormEssSup (f ∘ g) μ ≤ eLpNormEssSup f (Measure.map g μ) := by
  sorry

lemma eLpNormEssSup_map_eq_of_ae_inj {α β E} [MeasurableSpace α] [MeasurableSpace β] [ENorm E]
    {μ : Measure α} {f : β → E} {g : α → β}
    (hg : AEMeasurable g μ)
    (hinj : ∀ᵐ x ∂μ, ∀ y, g y = g x → y = x) :
    eLpNormEssSup (f ∘ g) μ = eLpNormEssSup f (Measure.map g μ) := by
  sorry

lemma eLpNormEssSup_comp_injective {α β E} [MeasurableSpace α] [MeasurableSpace β] [ENorm E]
    {μ : Measure α} {f : β → E} {g : α → β}
    (hg : Measurable g) (hinj : Function.Injective g) :
    eLpNormEssSup (f ∘ g) μ = eLpNormEssSup f (Measure.map g μ) := by
  sorry

lemma eLpNorm_comp_injective {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : β → E} {g : α → β}
    (hg : Measurable g) (hinj : Function.Injective g) :
    eLpNorm (f ∘ g) p μ = eLpNorm f p (Measure.map g μ) := by
  sorry

lemma eLpNormEssSup_liminf_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : ℕ → α → E} :
    eLpNormEssSup (fun x => liminf (fun n => f n x) atTop) μ
      ≤ liminf (fun n => eLpNormEssSup (f n) μ) atTop := by
  sorry

lemma eLpNorm_liminf_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : ℕ → α → E} :
    eLpNorm (fun x => liminf (fun n => f n x) atTop) p μ
      ≤ liminf (fun n => eLpNorm (f n) p μ) atTop := by
  sorry

lemma eLpNormEssSup_limSup_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : ℕ → α → E} :
    eLpNormEssSup (fun x => limsup (fun n => f n x) atTop) μ
      ≤ limsup (fun n => eLpNormEssSup (f n) μ) atTop := by
  sorry

lemma eLpNorm_limSup_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : ℕ → α → E} :
    eLpNorm (fun x => limsup (fun n => f n x) atTop) p μ
      ≤ limsup (fun n => eLpNorm (f n) p μ) atTop := by
  sorry

lemma MemLp.comp_tendsto {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞}
    {f : β → E} {g : ℕ → α → β} {h : α → β}
    (hg : ∀ n, AEMeasurable (g n) μ)
    (hf : MemLp f p (Measure.map h μ))
    (ht : Tendsto (fun n x => g n x) atTop (𝓟 (h ⁻¹' Set.univ))) :
    MemLp (fun x => f (h x)) p μ := by
  sorry

lemma eLpNorm_comp_tendsto_le {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞}
    {f : β → E} {g : ℕ → α → β} {h : α → β}
    (hg : ∀ n, AEMeasurable (g n) μ)
    (hf : AEStronglyMeasurable f (Measure.map h μ))
    (ht : Tendsto (fun n x => g n x) atTop (𝓟 (h ⁻¹' Set.univ))) :
    eLpNorm (fun x => f (h x)) p μ
      ≤ liminf (fun n => eLpNorm (fun x => f (g n x)) p μ) atTop := by
  sorry

lemma eLpNormEssSup_const_mul {α E} [MeasurableSpace α] [NormedRing E] [NormedAlgebra ℝ E]
    [ENorm E] {μ : Measure α} {f : α → E} {c : ℝ} :
    eLpNormEssSup (fun x => (c : E) * f x) μ = |c| * eLpNormEssSup f μ := by
  sorry

lemma eLpNorm_const_mul {α E} [MeasurableSpace α] [NormedRing E] [NormedAlgebra ℝ E]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {c : ℝ} :
    eLpNorm (fun x => (c : E) * f x) p μ = |c| * eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_indicator_le_indicator {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α} (hst : s ⊆ t) :
    eLpNormEssSup (s.indicator f) μ ≤ eLpNormEssSup (t.indicator f) μ := by
  sorry

lemma eLpNorm_indicator_le_indicator {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α} (hst : s ⊆ t) :
    eLpNorm (s.indicator f) p μ ≤ eLpNorm (t.indicator f) p μ := by
  sorry

lemma MemLp.compMeasurePreserving_fst {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    {f : α × β → E} (hf : MemLp f p (μ.prod ν)) :
    MemLp (fun x => f (x, Classical.choice ⟨(default : β)⟩)) p μ := by
  sorry

lemma eLpNorm_prod_le {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {ν : Measure β}
    {p : ℝ≥0∞} {f : α × β → E} :
    eLpNorm f p (μ.prod ν)
      ≤ ∫⁻ a, eLpNorm (fun b => f (a, b)) p ν ∂μ := by
  sorry

lemma MemLp.swap {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure (α × β)} {p : ℝ≥0∞}
    {f : α × β → E}
    (hf : MemLp f p μ) :
    MemLp (fun p : β × α => f (p.2, p.1)) p (Measure.map Prod.swap μ) := by
  sorry

lemma eLpNorm_swap {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure (α × β)} {p : ℝ≥0∞}
    {f : α × β → E} :
    eLpNorm (fun p : β × α => f (p.2, p.1)) p (Measure.map Prod.swap μ)
      = eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_biIndicator {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α} :
    eLpNormEssSup ((s ∩ t).indicator f) μ
      ≤ min (eLpNormEssSup (s.indicator f) μ) (eLpNormEssSup (t.indicator f) μ) := by
  sorry

lemma MemLp.bounded_of_support_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} [IsFiniteMeasure μ] {p : ℝ≥0∞}
    {f : α → E} {s : Set α} (hf : MemLp f p μ)
    (hfs : Function.support f ⊆ s) (hs : μ s < ∞) :
    ∃ C, 0 ≤ C ∧ ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C := by
  sorry

lemma eLpNorm_le_eLpNorm_of_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    {f : α → E} {s : Set α} :
    eLpNorm (s.indicator f) p μ ≤ eLpNorm f p μ := by
  sorry

lemma eLpNormEssSup_eq_essSup_ofReal {α} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℝ} :
    eLpNormEssSup f μ = essSup (fun x => ENNReal.ofReal (|f x|)) μ := by
  sorry

lemma eLpNormEssSup_le_ofReal {α} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℝ} {C : ℝ} (hC : ∀ᵐ x ∂μ, |f x| ≤ C) :
    eLpNormEssSup f μ ≤ ENNReal.ofReal C := by
  sorry

lemma eLpNorm_le_ofReal {α} [MeasurableSpace α] {μ : Measure α}
    {p : ℝ≥0∞} {f : α → ℝ} {C : ℝ}
    (hC : ∀ᵐ x ∂μ, |f x| ≤ C) :
    eLpNorm f p μ ≤ μ Set.univ ^ p.toReal⁻¹ * ENNReal.ofReal C := by
  sorry

lemma MemLp.max {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => max (f x) (g x)) p μ := by
  sorry

lemma MemLp.min {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : MemLp f p μ) (hg : MemLp g p μ) :
    MemLp (fun x => min (f x) (g x)) p μ := by
  sorry

lemma eLpNorm_max_le {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (fun x => max (f x) (g x)) p μ
      ≤ eLpNorm f p μ + eLpNorm g p μ := by
  sorry

lemma eLpNorm_min_le {α E} [MeasurableSpace α] [NormedLatticeAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (fun x => min (f x) (g x)) p μ
      ≤ eLpNorm f p μ + eLpNorm g p μ := by
  sorry

lemma MemLp.comp_measurableEmbedding {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    (e : α ↪ β) (he : MeasurableEmbedding e)
    {f : β → E} (hf : MemLp f p (Measure.map e μ)) :
    MemLp (fun x => f (e x)) p μ := by
  sorry

lemma eLpNorm_comp_measurableEmbedding {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    (e : α ↪ β) (he : MeasurableEmbedding e) {f : β → E} :
    eLpNorm (fun x => f (e x)) p μ = eLpNorm f p (Measure.map e μ) := by
  sorry

lemma MemLp.comp_equiv_measurePreserving {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    (e : α ≃ᵐ β) {f : β → E} (hf : MemLp f p ν)
    (hμ : Measure.map e μ = ν) :
    MemLp (fun x => f (e x)) p μ := by
  sorry

lemma eLpNorm_comp_equiv_measurePreserving {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    (e : α ≃ᵐ β) {f : β → E} (hμ : Measure.map e μ = ν) :
    eLpNorm (fun x => f (e x)) p μ = eLpNorm f p ν := by
  sorry
