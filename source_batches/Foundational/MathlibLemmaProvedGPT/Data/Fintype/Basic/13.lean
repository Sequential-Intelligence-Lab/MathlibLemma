import Mathlib

lemma Finset.card_univ_fin (n : ℕ) :
    (Finset.univ : Finset (Fin n)).card = n := by
  simpa [Fintype.card_fin] using
    (Finset.card_univ : (Finset.univ : Finset (Fin n)).card = Fintype.card (Fin n))