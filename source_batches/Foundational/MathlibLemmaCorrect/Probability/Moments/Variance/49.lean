import Mathlib

lemma evariance_comp_mul {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (fun ω => c * X ω) μ =
      ENNReal.ofReal (c ^ 2) * ProbabilityTheory.evariance X μ := by
  sorry
