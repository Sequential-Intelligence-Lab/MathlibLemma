import Mathlib

lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  simpa using (Finset.subset_empty_iff (s := s))