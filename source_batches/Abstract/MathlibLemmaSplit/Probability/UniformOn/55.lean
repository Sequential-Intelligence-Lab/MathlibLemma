import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_subtype
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (ht : t ⊆ s) (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn (Subtype.val ⁻¹' t) =
      (ProbabilityTheory.uniformOn s).map (fun x : s => (x : Ω)) := by
  sorry
