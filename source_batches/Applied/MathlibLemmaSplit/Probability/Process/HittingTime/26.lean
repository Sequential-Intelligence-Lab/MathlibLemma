import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_le_hittingAfter_of_subset
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι}
    (hsub : s ⊆ t) :
    hittingAfter u t n ≤ hittingAfter u s n ∨
    hittingAfter u s n = ⊤ := by
  sorry
