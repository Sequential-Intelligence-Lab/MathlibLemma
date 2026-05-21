import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_eq_coe_iff
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {i : ι} {ω : Ω} :
    hittingAfter u s n ω = i ↔
      hittingAfter u s n ω = (i : WithTop ι) := by
  sorry
