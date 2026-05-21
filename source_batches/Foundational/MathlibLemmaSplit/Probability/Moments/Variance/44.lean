import Mathlib

lemma variance_pos_of_not_ae_eq_const {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} (hX : AEMeasurable X μ)
    (hconst : ∀ c : ℝ, X ≠ᵐ[μ] fun _ => c) :
    0 < ProbabilityTheory.variance X μ := by
  sorry
