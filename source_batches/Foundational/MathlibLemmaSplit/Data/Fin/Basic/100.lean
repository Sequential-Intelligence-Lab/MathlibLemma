import Mathlib

lemma Fin.pred_inj {n : ℕ} {i j : Fin (n + 1)} (hi : i ≠ 0) (hj : j ≠ 0) :
    i.pred hi = j.pred hj ↔ i = j := by
  sorry
