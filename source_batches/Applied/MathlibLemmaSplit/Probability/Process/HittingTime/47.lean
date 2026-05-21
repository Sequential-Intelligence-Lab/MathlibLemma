import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_isLeast
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : ∃ j, n ≤ j ∧ u j ω ∈ s) :
    IsLeast {i : ι | n ≤ i ∧ u i ω ∈ s}
      (hittingAfter u s n ω).untopA := by
  sorry
