import Mathlib

lemma Fin.succ_pred {n : ℕ} {i : Fin (n + 1)} (h : i ≠ 0) (h' : i ≠ Fin.last n) :
    (i.pred h).succ = i := by
  sorry
