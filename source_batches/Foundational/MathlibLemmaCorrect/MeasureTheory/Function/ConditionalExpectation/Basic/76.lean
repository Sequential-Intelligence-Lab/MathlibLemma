import Mathlib

lemma condExp_indicator_const_eq_smul_prob {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α} [IsProbabilityMeasure μ]
    (s : Set α) (c : ℝ) :
    μ[s.indicator fun _ ↦ c|⊥] =
      fun _ ↦ μ.real s • c := by
  sorry
