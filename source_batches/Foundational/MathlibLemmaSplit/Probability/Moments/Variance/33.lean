import Mathlib

lemma variance_bounded_of_ae_le {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X : Ω → ℝ} {C : ℝ} (hX : AEMeasurable X μ)
    (hbound : ∀ᵐ ω ∂μ, |X ω| ≤ C) :
    ProbabilityTheory.variance X μ ≤ C ^ 2 := by
  sorry
