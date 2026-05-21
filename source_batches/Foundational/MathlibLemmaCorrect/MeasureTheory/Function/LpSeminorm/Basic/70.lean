import Mathlib

lemma eLpNorm_le_eLpNorm_of_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    {f : α → E} {s : Set α} :
    eLpNorm (s.indicator f) p μ ≤ eLpNorm f p μ := by
  sorry
