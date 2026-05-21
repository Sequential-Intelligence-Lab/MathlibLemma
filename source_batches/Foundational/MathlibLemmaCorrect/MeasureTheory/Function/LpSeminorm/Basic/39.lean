import Mathlib

lemma eLpNormEssSup_restrict_subset {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) :
    eLpNormEssSup f (μ.restrict s) ≤ eLpNormEssSup f (μ.restrict t) := by
  sorry
