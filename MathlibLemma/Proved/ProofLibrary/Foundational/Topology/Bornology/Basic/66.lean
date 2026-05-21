import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isBounded_empty_iff [Bornology α] :
    IsBounded (∅ : Set α) ↔ True := by
  constructor
  · intro _; trivial
  · intro _
    simpa using (isBounded_empty : IsBounded (∅ : Set α))
