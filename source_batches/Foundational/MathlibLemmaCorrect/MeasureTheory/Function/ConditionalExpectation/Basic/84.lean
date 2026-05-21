import Mathlib

lemma condExp_int_sub_condExp_eq_zero {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∫ x, (μ[f|m] x - f x) ∂μ = 0 := by
  sorry
