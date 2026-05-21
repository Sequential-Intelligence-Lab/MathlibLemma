import Mathlib

lemma Finset_card_univ_pi_fixed {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)] [Fintype (∀ i, α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  sorry