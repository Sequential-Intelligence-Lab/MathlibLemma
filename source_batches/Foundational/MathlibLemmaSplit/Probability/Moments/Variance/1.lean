import Mathlib

lemma evariance_mono_measure {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ ν : Measure Ω} (hμν : μ ≤ ν) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X μ ≤ ProbabilityTheory.evariance X ν := by
  sorry
