import Mathlib

lemma eLpNormEssSup_zero_iff_support_null {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} :
    eLpNormEssSup f μ = 0 ↔ μ (Function.support f) = 0 := by
  sorry
