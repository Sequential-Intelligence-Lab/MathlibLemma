import Mathlib

lemma Finset.ssubset_iff_exists_not_mem {α} {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ ∃ a ∈ t, a ∉ s := by
  sorry
