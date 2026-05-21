import Mathlib

lemma condExp_indicator_eq_condExp_on {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (f : α → ℝ) :
    μ[s.indicator f|m] =ᵐ[μ] s.indicator (μ[f|m]) := by
  sorry
