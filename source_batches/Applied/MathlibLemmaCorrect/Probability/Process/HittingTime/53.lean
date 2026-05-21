import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_ge_inf
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s t : Set β} {n : ι} :
    fun ω => max (hittingAfter u s n ω) (hittingAfter u t n ω)
      ≤ hittingAfter u (s ∩ t) n := by
  sorry
