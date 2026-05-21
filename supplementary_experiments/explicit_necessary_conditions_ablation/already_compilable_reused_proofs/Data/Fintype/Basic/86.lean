import Mathlib

lemma Finset.subset_univ_iff {α : Type*} [Fintype α] (s : Finset α) :
    s ⊆ Finset.univ ↔ True := by
  simp
