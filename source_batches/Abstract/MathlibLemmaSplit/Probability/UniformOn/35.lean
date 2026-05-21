import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_subset_eq_ratio
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hst : t ⊆ s) :
    ProbabilityTheory.uniformOn s t =
      (Nat.card t : ℝ≥0∞) / Nat.card s := by
  sorry
