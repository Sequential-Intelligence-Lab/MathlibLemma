import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_pi_iff [∀ i, Bornology (α i)] {s : Set (∀ i, α i)} :
    IsBounded s ↔ ∀ i, IsBounded ((fun f => f i) '' s : Set (α i)) := by
  sorry
