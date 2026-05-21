import Mathlib

lemma Finset.card_univ_pi {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  sorry
