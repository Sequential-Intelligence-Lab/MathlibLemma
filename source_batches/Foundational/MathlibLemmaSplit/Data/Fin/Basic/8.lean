import Mathlib

lemma Fin.zero_lt_last' {n : ℕ} [NeZero (n + 1)] : (0 : Fin (n + 1)) < Fin.last n := by
  sorry
