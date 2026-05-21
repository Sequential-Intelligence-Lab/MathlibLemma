import Mathlib

lemma eLpNorm_le_add_of_nonneg {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hf : 0 ≤ eLpNorm f p μ) :
    eLpNorm f p μ ≤ eLpNorm (f + g) p μ + eLpNorm g p μ := by
  sorry
