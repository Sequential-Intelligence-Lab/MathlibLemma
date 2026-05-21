import Mathlib

lemma Finset.subset_singleton_iff {α} [DecidableEq α] {a : α} {s : Finset α} :
    s ⊆ {a} ↔ (∀ b ∈ s, b = a) := by
  sorry
