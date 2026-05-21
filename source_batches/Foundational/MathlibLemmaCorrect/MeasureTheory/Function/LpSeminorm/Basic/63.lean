import Mathlib

lemma eLpNorm_indicator_le_indicator {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α} (hst : s ⊆ t) :
    eLpNorm (s.indicator f) p μ ≤ eLpNorm (t.indicator f) p μ := by
  sorry
