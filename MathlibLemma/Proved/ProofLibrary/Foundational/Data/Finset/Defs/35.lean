import Mathlib

lemma Finset.subset_iff_subset_coe {α} {s t : Finset α} :
    s ⊆ t ↔ (s : Set α) ⊆ (t : Set α) := by
  simpa using (Finset.subset_iff (s := s) (t := t))
