import Mathlib

lemma Finset.ssubset_univ_iff {α} [Fintype α] {s : Finset α} :
    s ⊂ (Finset.univ : Finset α) ↔ ∃ a : α, a ∉ s := by
  sorry
