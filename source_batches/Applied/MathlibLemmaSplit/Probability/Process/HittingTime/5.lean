import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_le_hittingBtwn
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} :
    (hittingAfter u s n ≤ fun ω ↦ (hittingBtwn u s n m ω : WithTop ι)) := by
  sorry
