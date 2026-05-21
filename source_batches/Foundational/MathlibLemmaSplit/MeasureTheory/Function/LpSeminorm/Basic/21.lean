import Mathlib

lemma eLpNorm_add_le_add {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g h : α → E} :
    eLpNorm (f + g) p μ ≤ eLpNorm (f + h) p μ + eLpNorm (h + g) p μ := by
  sorry
