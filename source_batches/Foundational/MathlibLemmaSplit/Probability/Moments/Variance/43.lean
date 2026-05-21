import Mathlib

lemma evariance_smul_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (c • X) μ ≤
      ENNReal.ofReal (c ^ 2) * ProbabilityTheory.evariance X μ := by
  sorry
