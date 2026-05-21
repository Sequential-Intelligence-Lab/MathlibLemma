import Mathlib

lemma Multiset.univ_eq_coe (α : Type*) [Fintype α] :
    (Finset.univ : Finset α).val = (Multiset.universe α) := by
  sorry
