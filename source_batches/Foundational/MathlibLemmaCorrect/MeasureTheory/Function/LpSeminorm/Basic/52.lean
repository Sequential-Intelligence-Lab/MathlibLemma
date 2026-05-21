import Mathlib

lemma eLpNormEssSup_comp_injective {α β E} [MeasurableSpace α] [MeasurableSpace β] [ENorm E]
    {μ : Measure α} {f : β → E} {g : α → β}
    (hg : Measurable g) (hinj : Function.Injective g) :
    eLpNormEssSup (f ∘ g) μ = eLpNormEssSup f (Measure.map g μ) := by
  sorry
