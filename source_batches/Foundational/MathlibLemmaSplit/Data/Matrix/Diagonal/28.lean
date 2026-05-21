import Mathlib

lemma diagonal_pow [Semiring α] [DecidableEq n] (d : n → α) (k : ℕ) :
    (diagonal d) ^ k = diagonal fun i => (d i) ^ k := by
  sorry
