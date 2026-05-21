import Mathlib

lemma variance_smul_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} (c : ℝ) (X : Ω → ℝ) :
    ProbabilityTheory.variance (c • X) μ ≤ c ^ 2 * ProbabilityTheory.variance X μ := by
  sorry
