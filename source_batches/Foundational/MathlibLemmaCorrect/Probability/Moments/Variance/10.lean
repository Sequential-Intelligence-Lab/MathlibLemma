import Mathlib

lemma evariance_eq_zero_iff_expectation_eq {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance X μ = 0 ↔ X =ᵐ[μ] fun _ => μ[X] := by
  sorry
