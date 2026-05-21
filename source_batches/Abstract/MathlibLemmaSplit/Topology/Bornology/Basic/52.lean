import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_multiset_attach [Bornology α]
    (s : Multiset α) :
    IsBounded (↑s.toFinset : Set α) := by
  sorry
