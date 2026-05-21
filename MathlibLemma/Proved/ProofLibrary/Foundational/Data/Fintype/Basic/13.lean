import Mathlib

lemma Finset.card_univ_fin (n : ℕ) :
    (Finset.univ : Finset (Fin n)).card = n := by
  classical
  -- `Finset.card_univ` gives the cardinality as `Fintype.card (Fin n)`,
  -- and `Fintype.card_fin` identifies that with `n`.
  simpa [Fintype.card_fin] using
    (Finset.card_univ : (Finset.univ : Finset (Fin n)).card = Fintype.card (Fin n))
