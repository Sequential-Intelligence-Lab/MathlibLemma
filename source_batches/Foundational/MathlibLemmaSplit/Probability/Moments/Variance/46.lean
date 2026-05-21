import Mathlib

lemma variance_bound_of_ae_bound [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {a b : ℝ}
    (h : ∀ᵐ ω ∂μ, X ω ∈ Set.Icc a b) (hX : AEMeasurable X μ) :
    ProbabilityTheory.variance X μ ≤ (b - a) ^ 2 := by
  sorry
