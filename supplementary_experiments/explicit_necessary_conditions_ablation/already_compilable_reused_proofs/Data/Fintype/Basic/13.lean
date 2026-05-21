import Mathlib

lemma Finset.card_univ_fin (n : ℕ) :
    (Finset.univ : Finset (Fin n)).card = n := by
  simp
