import Mathlib

lemma Finset.eq_univ_iff_forall {α} [Fintype α] (s : Finset α) :
    s = (Finset.univ : Finset α) ↔ ∀ a : α, a ∈ s := by
  sorry
