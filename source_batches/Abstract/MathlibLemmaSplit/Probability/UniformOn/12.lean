import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_eq_count_cond
    [MeasurableSingletonClass Ω]
    {s : Set Ω} :
    ProbabilityTheory.uniformOn s =
      Measure.count[|s] := by
  sorry

/-! ### 2. Interactions with products and pushforwards -/
