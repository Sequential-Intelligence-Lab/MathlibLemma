import Mathlib

lemma eLpNormEssSup_pos_iff {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} :
    0 < eLpNormEssSup f μ ↔ μ {x | f x ≠ 0} ≠ 0 := by
  sorry
