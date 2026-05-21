import Mathlib

lemma Finset_card_univ_pi_fixed {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)] [Fintype (∀ i, α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  simpa [Nat.card_eq_fintype_card, Finset.card_univ] using (Nat.card_pi (β := α))
