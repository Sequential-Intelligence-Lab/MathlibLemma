import Mathlib

lemma Fin.last_ne_zero {n : ℕ} [NeZero (n + 1)] : (Fin.last n : Fin (n + 1)) ≠ 0 := by
  sorry
