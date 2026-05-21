import Mathlib

lemma variance_le_expectation_sq' [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ ≤ μ[X ^ 2] := by
  sorry
