import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_mono_set
    [Preorder ι] [InfSet ι] {u : ι → Ω → β} {s t : Set β} {n : ι}
    (hsub : s ⊆ t) :
    hittingAfter u s n ≤ hittingAfter u t n := by
  sorry
