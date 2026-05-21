import Mathlib

lemma condExp_eq_integral_on_univ {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (f : α → ℝ) :
    μ[f|⊥] = fun _ ↦ ∫ x, f x ∂μ := by
  sorry
