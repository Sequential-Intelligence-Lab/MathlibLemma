import Mathlib

lemma Finset.ssubset_iff {α} {s t : Finset α} :
    s ⊂ t ↔ s ⊆ t ∧ ∃ a ∈ t, a ∉ s := by
  sorry
