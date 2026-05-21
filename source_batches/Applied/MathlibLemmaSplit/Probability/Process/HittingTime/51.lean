import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_max_left
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s : Set β} {n₁ n₂ m : ι} :
    hittingBtwn u s (max n₁ n₂) m =
      fun ω => max (hittingBtwn u s n₁ m ω) (hittingBtwn u s n₂ m ω) := by
  sorry
