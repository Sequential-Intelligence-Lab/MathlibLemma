import Mathlib

lemma eLpNormEssSup_biIndicator {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {s t : Set α} :
    eLpNormEssSup ((s ∩ t).indicator f) μ
      ≤ min (eLpNormEssSup (s.indicator f) μ) (eLpNormEssSup (t.indicator f) μ) := by
  sorry
