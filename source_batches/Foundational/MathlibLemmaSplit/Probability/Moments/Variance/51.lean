import Mathlib

lemma variance_comp_neg {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance (fun ω => -X ω) μ =
      ProbabilityTheory.variance X μ := by
  sorry
