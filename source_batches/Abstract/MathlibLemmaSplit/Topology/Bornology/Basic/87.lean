import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_range_equiv [Bornology α β]
    (e : α ≃ β) :
    IsBounded (Set.range e) := by
  sorry
