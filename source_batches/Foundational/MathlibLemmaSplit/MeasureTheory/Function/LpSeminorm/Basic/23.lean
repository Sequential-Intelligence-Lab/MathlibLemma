import Mathlib

lemma eLpNorm_pos_iff {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    0 < eLpNorm f p μ ↔ (μ {x | f x ≠ 0} ≠ 0 ∧ p ≠ 0) := by
  sorry
