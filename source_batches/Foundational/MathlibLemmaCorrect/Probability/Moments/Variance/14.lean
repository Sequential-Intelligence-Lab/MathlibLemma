import Mathlib

lemma variance_eq_toReal_evariance {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.variance X μ = (ProbabilityTheory.evariance X μ).toReal := by
  sorry
