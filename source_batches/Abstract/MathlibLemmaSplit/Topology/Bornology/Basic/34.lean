import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_Inter_iff [Bornology α] {s : ι → Set α} :
    IsBounded (⋂ i, s i) ↔ ∀ᶠ i in Filter.cofinite, IsBounded (s i) := by
  sorry
