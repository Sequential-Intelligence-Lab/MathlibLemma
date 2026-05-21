import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_pos_iff {Ω} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) :
    0 < ProbabilityTheory.uniformOn s t ↔ (s ∩ t).Nonempty := by
  sorry
