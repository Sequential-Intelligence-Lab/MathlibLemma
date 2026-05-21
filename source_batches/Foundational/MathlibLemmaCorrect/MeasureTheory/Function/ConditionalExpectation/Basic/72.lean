import Mathlib

lemma condExp_of_measurableSet_eq_prob {α}
    [IsProbabilityMeasure (μ : Measure α)]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (s : Set α) (hs : MeasurableSet[m] s) :
    μ[s.indicator (fun _ : α ↦ (1 : ℝ))|⊥] =
      fun _ ↦ μ.real s := by
  sorry
