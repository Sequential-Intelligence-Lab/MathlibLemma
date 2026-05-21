import Mathlib

lemma evariance_restrict_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (s : Set Ω) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X (μ.restrict s) ≤ ProbabilityTheory.evariance X μ := by
  sorry
