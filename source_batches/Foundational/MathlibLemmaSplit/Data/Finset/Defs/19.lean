import Mathlib

lemma Finset.univ_subset_iff {α} [Fintype α] (s : Finset α) :
    (Finset.univ : Finset α) ⊆ s ↔ ∀ a : α, a ∈ s := by
  sorry
