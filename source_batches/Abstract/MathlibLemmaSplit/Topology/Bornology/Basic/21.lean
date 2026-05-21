import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_subsingleton [Bornology α] {s : Set α}
    (hs : s.Subsingleton) (hne : s.Nonempty) :
    IsBounded s := by
  sorry
