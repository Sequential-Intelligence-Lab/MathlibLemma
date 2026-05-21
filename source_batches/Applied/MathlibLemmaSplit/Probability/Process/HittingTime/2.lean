import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_anti_mono_left
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β} {s : Set β} {n₁ n₂ m : ι}
    (hn : n₁ ≤ n₂) :
    hittingBtwn u s n₂ m ≤ hittingBtwn u s n₁ m := by
  sorry
