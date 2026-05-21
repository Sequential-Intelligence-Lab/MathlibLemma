import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_apply_singleton_eq
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) {x : Ω} :
    ProbabilityTheory.uniformOn s {x} =
      if x ∈ s then (1 : ℝ≥0∞) / Nat.card s else 0 := by
  sorry
