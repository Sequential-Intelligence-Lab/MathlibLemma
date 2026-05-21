import Mathlib

lemma eLpNormEssSup_map {α β E} [MeasurableSpace α] [MeasurableSpace β] [ENorm E]
    {μ : Measure α} {f : β → E} {g : α → β}
    (hg : AEMeasurable g μ) :
    eLpNormEssSup (f ∘ g) μ ≤ eLpNormEssSup f (Measure.map g μ) := by
  sorry
