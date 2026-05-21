import Mathlib

lemma evariance_sub_const [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω)
    (X : Ω → ℝ) (c : ℝ) (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance (fun ω => X ω - c) μ =
      ProbabilityTheory.evariance X μ := by
  sorry
