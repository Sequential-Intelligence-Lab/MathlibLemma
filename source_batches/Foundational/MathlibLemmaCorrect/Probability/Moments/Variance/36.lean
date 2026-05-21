import Mathlib

lemma variance_le_of_ae_bound_sq [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X : Ω → ℝ} {C : ℝ}
    (hX : AEMeasurable X μ)
    (hbound : ∀ᵐ ω ∂μ, (X ω - μ[X]) ^ 2 ≤ C ^ 2) :
    ProbabilityTheory.variance X μ ≤ C ^ 2 := by
  sorry
