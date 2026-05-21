import Mathlib

lemma Fin.castSucc_orderIso_subtype {n : ℕ} :
    OrderIso (Fin n) {i : Fin (n + 1) // i < Fin.last n} := by
  sorry
