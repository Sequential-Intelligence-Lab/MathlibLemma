import Mathlib

lemma Finset.subset_insert_iff {α} [DecidableEq α] {a : α} {s t : Finset α} :
    s ⊆ insert a t ↔ (s ⊆ t ∧ a ∈ s → a ∈ t) := by
  sorry
