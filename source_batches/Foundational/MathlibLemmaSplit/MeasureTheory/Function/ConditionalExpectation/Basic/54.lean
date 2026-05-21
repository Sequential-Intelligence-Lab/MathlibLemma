import Mathlib

lemma condExp_indicator_compl_eq_condExp_on_compl {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (f : α → ℝ) :
    μ[sᶜ.indicator f|m] =ᵐ[μ] sᶜ.indicator (μ[f|m]) := by
  sorry
