import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_Union_iff [Bornology α] {s : ι → Set α} :
    IsCobounded (⋃ i, s i) ↔ ∀ᶠ i in Filter.cofinite, IsCobounded (s i) := by
  sorry
