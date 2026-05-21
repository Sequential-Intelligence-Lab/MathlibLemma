import Mathlib

lemma evariance_const_sub [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => c - X ω) μ =
      ProbabilityTheory.evariance X μ := by
  sorry
