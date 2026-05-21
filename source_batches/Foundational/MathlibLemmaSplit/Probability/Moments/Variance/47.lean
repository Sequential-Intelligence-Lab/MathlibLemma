import Mathlib

lemma variance_nonneg_real {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.variance X μ := by
  sorry
