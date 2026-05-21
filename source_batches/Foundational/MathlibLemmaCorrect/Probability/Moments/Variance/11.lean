import Mathlib

lemma variance_eq_zero_iff_ae_eq_expectation {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ = 0 ↔ X =ᵐ[μ] fun _ => μ[X] := by
  sorry
