import Mathlib

lemma Finset.univ_eq_iff_subset {α : Type*} [Fintype α] (s : Finset α) :
    Finset.univ = s ↔ ∀ x, x ∈ s := by
  simpa [eq_comm] using (Finset.eq_univ_iff_forall (s := s))
