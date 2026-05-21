import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_anti_mono_start
    [ConditionallyCompleteLinearOrder ι] [InfSet ι] {u : ι → Ω → β} {s : Set β}
    {n₁ n₂ : ι} (hn : n₁ ≤ n₂) :
    hittingAfter u s n₂ ≤ hittingAfter u s n₁ := by
  sorry
