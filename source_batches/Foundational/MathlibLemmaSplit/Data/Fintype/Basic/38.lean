import Mathlib

lemma Finset.subset_univ_of_fintype (s : Finset α) [Fintype α] :
    s ⊆ Finset.univ := by
  simp
