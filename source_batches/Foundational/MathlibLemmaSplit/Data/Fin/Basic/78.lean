import Mathlib

lemma Fin.rev_zero {n : ℕ} [NeZero n] : Fin.rev (0 : Fin n) = Fin.last (n - 1) := by
  sorry
