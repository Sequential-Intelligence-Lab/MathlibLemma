import Mathlib

lemma condExp_integral_eq_integral {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, μ[f|m] x ∂μ = ∫ x, f x ∂μ := by
  sorry
