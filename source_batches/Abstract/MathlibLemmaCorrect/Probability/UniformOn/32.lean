import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_inter_card_ratio
    [MeasurableSingletonClass Ω]
    {s t u : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ProbabilityTheory.uniformOn s (t ∩ u) =
      (Nat.card (s ∩ t ∩ u) : ℝ≥0∞) / Nat.card s := by
  sorry
