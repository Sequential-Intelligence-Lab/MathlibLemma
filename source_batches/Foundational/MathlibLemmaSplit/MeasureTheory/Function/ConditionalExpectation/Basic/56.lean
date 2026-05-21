import Mathlib

lemma condExp_indicator_inter {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s t : Set α) (f : α → ℝ) :
    μ[(s ∩ t).indicator f|m] =ᵐ[μ]
      s.indicator (t.indicator (μ[f|m])) := by
  sorry
