import Mathlib

lemma MemLp.ae_bound_indicator {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E}
    (hf : MemLp f p μ) {s : Set α} (hs : MeasurableSet s) :
    MemLp (s.indicator f) p μ := by
  sorry
