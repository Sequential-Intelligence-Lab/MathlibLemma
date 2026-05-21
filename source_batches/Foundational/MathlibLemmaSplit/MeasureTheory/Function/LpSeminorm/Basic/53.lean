import Mathlib

lemma eLpNorm_comp_injective {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : β → E} {g : α → β}
    (hg : Measurable g) (hinj : Function.Injective g) :
    eLpNorm (f ∘ g) p μ = eLpNorm f p (Measure.map g μ) := by
  sorry
