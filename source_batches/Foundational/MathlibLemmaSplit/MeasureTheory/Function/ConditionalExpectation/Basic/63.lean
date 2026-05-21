import Mathlib

lemma condExp_eq_zero_iff_integral_zero {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f : α → ℝ}
    (hf : AEStronglyMeasurable[m] f μ) :
    μ[f|m] =ᵐ[μ] 0 ↔
      ∀ s, MeasurableSet[m] s → ∫ x in s, f x ∂μ = 0 := by
  sorry
