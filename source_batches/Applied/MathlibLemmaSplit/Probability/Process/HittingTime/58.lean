import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_ne_top_of_exists
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : ∃ j, n ≤ j ∧ u j ω ∈ s) :
    hittingAfter u s n ω ≠ ⊤ := by
  sorry
