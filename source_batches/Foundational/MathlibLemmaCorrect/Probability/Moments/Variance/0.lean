import Mathlib

lemma evariance_nonneg {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω} (X : Ω → ℝ) :
    0 ≤ ProbabilityTheory.evariance X μ := by
  sorry
