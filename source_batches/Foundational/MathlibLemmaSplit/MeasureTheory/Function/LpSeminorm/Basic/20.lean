import Mathlib

lemma eLpNorm_add_le_max_two {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E} :
    eLpNorm (f + g) p μ ≤ 2 * max (eLpNorm f p μ) (eLpNorm g p μ) := by
  sorry
