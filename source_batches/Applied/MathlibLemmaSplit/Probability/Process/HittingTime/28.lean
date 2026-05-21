import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_le_hittingAfter_of_process_le
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] [Preorder β]
    {u v : ι → Ω → β} {s : Set β} {n : ι}
    (hmono : ∀ i ω, u i ω ≤ v i ω)
    (hs_up : IsOrderClosed s) :
    hittingAfter u s n ≤ hittingAfter v s n := by
  sorry
