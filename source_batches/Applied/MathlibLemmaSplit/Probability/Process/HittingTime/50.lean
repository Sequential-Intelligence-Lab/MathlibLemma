import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Bounds and comparison lemmas
--------------------------------------------------------------------------------

lemma hittingBtwn_min_right
    [ConditionallyCompleteLinearOrder ι]
    {u : ι → Ω → β} {s : Set β} {n m₁ m₂ : ι} :
    hittingBtwn u s n (min m₁ m₂) =
      fun ω => min (hittingBtwn u s n m₁ ω) (hittingBtwn u s n m₂ ω) := by
  sorry
