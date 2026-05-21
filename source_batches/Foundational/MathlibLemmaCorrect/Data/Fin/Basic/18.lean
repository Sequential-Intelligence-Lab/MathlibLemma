import Mathlib

lemma Fin.pred_succ {n : ℕ} (i : Fin n) : i.succ.pred (by intro h; simpa using congrArg Fin.val h) = i := by
  sorry
