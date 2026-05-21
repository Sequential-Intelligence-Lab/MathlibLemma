import Mathlib

lemma condExp_integral_sub_condExp {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, (f x - μ[f|m] x) ∂μ = 0 := by
  sorry
