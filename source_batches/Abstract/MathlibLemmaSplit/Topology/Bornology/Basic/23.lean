import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_diff_iff [Bornology α] {s t : Set α} :
    IsBounded (s \ t) ↔ IsBounded s ∧ IsCobounded t := by
  sorry
