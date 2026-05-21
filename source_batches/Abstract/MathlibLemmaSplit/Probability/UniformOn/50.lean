import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_monotone_increasing_family
    [MeasurableSingletonClass Ω]
    {s : ℕ → Set Ω} (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hmono : ∀ n, s n ⊆ s (n+1)) :
    Monotone (fun n => ProbabilityTheory.uniformOn (s n)) := by
  sorry
