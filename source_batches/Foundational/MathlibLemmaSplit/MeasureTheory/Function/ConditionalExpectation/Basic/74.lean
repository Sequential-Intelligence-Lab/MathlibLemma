import Mathlib

lemma condExp_average_eq_integral {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (f : α → ℝ) :
    μ[f|⊥] = fun _ ↦ ∫ x, f x ∂μ := by
  sorry
