import Mathlib

lemma Finset.ssubset_of_subset_of_ssubset' {α} {s t u : Finset α}
    (h₁ : s ⊆ t) (h₂ : t ⊂ u) : s ⊂ u := by
  exact Finset.ssubset_of_subset_of_ssubset h₁ h₂
