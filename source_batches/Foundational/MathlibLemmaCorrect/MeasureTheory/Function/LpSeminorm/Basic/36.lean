import Mathlib

lemma MemLp.restrict_univ {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    MemLp f p (μ.restrict Set.univ) ↔ MemLp f p μ := by
  sorry
