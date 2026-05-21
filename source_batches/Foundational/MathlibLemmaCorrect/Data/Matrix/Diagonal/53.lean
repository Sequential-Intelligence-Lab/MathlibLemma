import Mathlib

lemma diagonal_trace_eq_sum [Semiring α] [DecidableEq n] (d : n → α) :
    Matrix.trace (diagonal d) = ∑ i, d i := by
  sorry
