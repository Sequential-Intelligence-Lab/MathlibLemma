import Mathlib

lemma condExp_bound_of_bound {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (B : ℝ) (hf : ∀ᵐ x ∂μ, |f x| ≤ B) :
    ∀ᵐ x ∂μ, |μ[f|m] x| ≤ B := by
  sorry
