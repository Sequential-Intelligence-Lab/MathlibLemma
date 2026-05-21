import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_add
    [MeasurableSingletonClass Ω]
    {s t : Set Ω}
    (hs : s.Finite) (hs' : s.Nonempty)
    (ht : t.Finite) (ht' : t.Nonempty)
    (hdisj : Disjoint s t) :
    ProbabilityTheory.uniformOn (s ∪ t) =
      ((Nat.card s : ℝ≥0∞) / (Nat.card (s ∪ t)) : ℝ≥0∞) •
        ProbabilityTheory.uniformOn s +
      ((Nat.card t : ℝ≥0∞) / (Nat.card (s ∪ t)) : ℝ≥0∞) •
        ProbabilityTheory.uniformOn t := by
  sorry
