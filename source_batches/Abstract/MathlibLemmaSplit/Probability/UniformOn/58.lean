import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_intersection_family
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {ι : Type*} (A : ι → Set Ω) (hfin : Finite ι) :
    ProbabilityTheory.uniformOn s (⋂ i, A i) =
      ?m_1 := by
  /- placeholder: some combinatorial expression in terms of cardinals -/
  sorry
