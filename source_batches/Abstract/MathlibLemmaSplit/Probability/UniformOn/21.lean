import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma cond_uniformOn_eq_uniformOn_inter
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    (ht : MeasurableSet t) :
    ProbabilityTheory.cond (ProbabilityTheory.uniformOn s) t =
      ProbabilityTheory.uniformOn (s ∩ t) := by
  sorry
