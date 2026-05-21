import Mathlib

lemma memLp_restrict_subset {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hst : s ⊆ t) (hf : MemLp f p (μ.restrict t)) :
    MemLp f p (μ.restrict s) := by
  sorry
