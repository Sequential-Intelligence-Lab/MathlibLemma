import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_congr
    [MeasurableSingletonClass Ω]
    {s t : Set Ω}
    (h : s =ᵣ t) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry
