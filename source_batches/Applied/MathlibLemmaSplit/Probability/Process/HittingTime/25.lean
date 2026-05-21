import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Relations between different hitting times
--------------------------------------------------------------------------------

lemma hittingBtwn_le_hittingBtwn_of_subset
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι}
    (hsub : s ⊆ t) :
    hittingBtwn u t n m ≤ hittingBtwn u s n m ∨
    hittingBtwn u s n m = m := by
  sorry
