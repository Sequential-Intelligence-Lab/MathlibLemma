import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_invariant_finset_perm
    [MeasurableSingletonClass Ω]
    {ι : Type*} [Fintype ι]
    (s : Finset ι) (σ : Equiv.Perm ι) :
    ProbabilityTheory.uniformOn (↑s : Set ι) =
      ProbabilityTheory.uniformOn (σ '' (↑s : Set ι)) := by
  sorry
