import Mathlib

lemma variance_indicator_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {s : Set Ω} (hs : MeasurableSet s) :
    ProbabilityTheory.variance (s.indicator (fun _ : Ω => 1 : Ω → ℝ)) μ =
      μ s * (1 - μ s) := by
  sorry
