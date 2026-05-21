import Mathlib

lemma condExp_integral_sub_condExp_eq_zero {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ∫ x, (f x - μ[f|m] x) ∂μ = 0 := by
  sorry
