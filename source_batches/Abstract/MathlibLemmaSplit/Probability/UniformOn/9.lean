import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_apply_eq_card_inter_div_card
    [MeasurableSingletonClass Ω]
    [Fintype Ω]
    (s t : Set Ω) :
    ProbabilityTheory.uniformOn Set.univ t =
      (Nat.card (s ∩ t) : ℝ≥0∞) / Fintype.card Ω := by
  sorry
