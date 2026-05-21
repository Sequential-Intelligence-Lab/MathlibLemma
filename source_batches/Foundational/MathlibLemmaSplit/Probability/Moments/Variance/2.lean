import Mathlib

lemma evariance_restrict_subset {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s t : Set Ω} (hst : s ⊆ t) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X (μ.restrict s) ≤
      ProbabilityTheory.evariance X (μ.restrict t) := by
  sorry
