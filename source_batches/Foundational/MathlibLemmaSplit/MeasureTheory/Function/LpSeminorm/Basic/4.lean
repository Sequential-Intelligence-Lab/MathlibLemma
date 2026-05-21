import Mathlib

lemma eLpNorm'_const_mul_measure {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f : α → E} (c : ℝ≥0∞) (q : ℝ) :
    eLpNorm' f q (c • μ) = c ^ (1 / q) * eLpNorm' f q μ := by
  sorry
