import Mathlib

lemma evariance_le_expectation_sq [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance X μ ≤ ENNReal.ofReal (μ[X ^ 2]) := by
  sorry
