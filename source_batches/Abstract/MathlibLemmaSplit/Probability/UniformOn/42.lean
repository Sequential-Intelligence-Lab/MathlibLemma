import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma empirical_measure_eq_uniformOn
    [MeasurableSingletonClass X]
    {n : ℕ} {x : Fin n → X} :
    ProbabilityTheory.empiricalMeasure x =
      ProbabilityTheory.uniformOn (Set.range x) := by
  sorry
