import Mathlib

lemma evariance_comp_neg {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun ω => -X ω) μ =
      ProbabilityTheory.evariance X μ := by
  sorry
