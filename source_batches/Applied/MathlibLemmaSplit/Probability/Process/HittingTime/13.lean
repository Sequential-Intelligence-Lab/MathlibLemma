import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_inter_ge_sup
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s t : Set β} {n m : ι} :
    fun ω => max (hittingBtwn u s n m ω) (hittingBtwn u t n m ω)
      ≤ hittingBtwn u (s ∩ t) n m := by
  sorry
