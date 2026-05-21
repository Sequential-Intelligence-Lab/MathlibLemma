import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_mono_right'
    [ConditionallyCompleteLinearOrder ι] {u : ι → Ω → β} {s : Set β} {n m₁ m₂ : ι}
    (hm : m₁ ≤ m₂) :
    hittingBtwn u s n m₁ ≤ hittingBtwn u s n m₂ := by
  sorry
