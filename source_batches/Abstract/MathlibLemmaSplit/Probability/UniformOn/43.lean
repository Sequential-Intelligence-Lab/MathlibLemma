import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma empirical_measure_bind_uniformOn
    [MeasurableSingletonClass X]
    {n : ℕ} {x : Fin n → X} {f : X → Measure X} :
    ProbabilityTheory.empiricalMeasure x >>= f =
      (ProbabilityTheory.uniformOn (Set.range x)).bind f := by
  sorry

/-! ### 9. Martingales / filtrations with uniformOn -/

variable {Ω₀ : Type*} [MeasurableSpace Ω₀]
