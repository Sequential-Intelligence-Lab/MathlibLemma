import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Basic structural and order lemmas for hittingBtwn / hittingAfter
--------------------------------------------------------------------------------

lemma hittingBtwn_mono_set
    [Preorder ι] [InfSet ι] {u : ι → Ω → β} {s t : Set β} {n m : ι}
    (hsub : s ⊆ t) :
    hittingBtwn u s n m ≤ hittingBtwn u t n m := by
  sorry
