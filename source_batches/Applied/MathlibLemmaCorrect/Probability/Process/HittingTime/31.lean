import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_int_shift
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n k : ι} :
    hittingAfter (fun i ω => u (i + k) ω) s n
      = fun ω ↦ (hittingAfter u s (n + k) ω) - k := by
  sorry
