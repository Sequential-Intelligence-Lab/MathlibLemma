import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_le_hittingBtwn_of_process_le
    [ConditionallyCompleteLinearOrder ι] [Preorder β]
    {u v : ι → Ω → β} {s : Set β} {n m : ι}
    (hmono : ∀ i ω, u i ω ≤ v i ω)
    (hs_up : IsOrderClosed s) :
    hittingBtwn u s n m ≤ hittingBtwn v s n m := by
  sorry
