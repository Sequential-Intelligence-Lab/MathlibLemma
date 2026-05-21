import Mathlib

lemma variance_ae_eq_const {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {c : ℝ} (h : X =ᵐ[μ] fun _ => c) :
    ProbabilityTheory.variance X μ = 0 := by
  sorry
