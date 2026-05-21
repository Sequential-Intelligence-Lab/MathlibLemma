import Mathlib

lemma evariance_ae_eq_of_eq_on {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} (h : X =ᵐ[μ] Y) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance Y μ := by
  sorry
