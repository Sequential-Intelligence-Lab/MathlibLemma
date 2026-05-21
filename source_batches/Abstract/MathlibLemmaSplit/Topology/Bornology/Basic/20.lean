import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_range [Bornology α] {f : β → α}
    (hf : Tendsto f Filter.cofinite (cobounded α)) :
    IsBounded (Set.range f) := by
  sorry
