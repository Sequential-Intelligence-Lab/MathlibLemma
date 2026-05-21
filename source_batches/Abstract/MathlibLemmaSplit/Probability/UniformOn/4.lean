import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_eq_uniformOn_of_eqOn
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (ht : t.Finite)
    (h : s = t) :
    ProbabilityTheory.uniformOn s = ProbabilityTheory.uniformOn t := by
  sorry
