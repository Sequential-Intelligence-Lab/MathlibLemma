import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma stoppedValue_hittingAfter_eq
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} {ω : Ω}
    (h : hittingAfter u s n ω ≠ ⊤) :
    stoppedValue u (hittingAfter u s n) ω
      = u (hittingAfter u s n ω).untopA ω := by
  sorry
