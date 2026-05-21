import Mathlib

lemma eLpNorm_restrict_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) :
    eLpNorm f p (μ.restrict s) ≤ eLpNorm f p (μ.restrict t) := by
  sorry
