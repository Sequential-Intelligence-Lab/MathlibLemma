import Mathlib

lemma condExp_sub_eq_zero_iff {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hf : AEStronglyMeasurable[m] f μ)
    (hg : AEStronglyMeasurable[m] g μ) :
    μ[f - g|m] =ᵐ[μ] 0 ↔
      ∀ s, MeasurableSet[m] s → ∫ x in s, f x ∂μ = ∫ x in s, g x ∂μ := by
  sorry
