import Mathlib

lemma eLpNorm_sunion {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    eLpNorm ((s ∪ t).indicator f) p μ
      ≤ eLpNorm (s.indicator f) p μ + eLpNorm (t.indicator f) p μ := by
  sorry
