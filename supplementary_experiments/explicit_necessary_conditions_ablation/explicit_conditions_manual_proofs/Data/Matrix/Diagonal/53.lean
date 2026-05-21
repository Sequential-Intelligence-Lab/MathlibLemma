import Mathlib

lemma diagonal_trace_eq_sum' {α n} [Fintype n] [DecidableEq n] [Semiring α] (d : n → α) :
    Matrix.trace (Matrix.diagonal d) = ∑ i, d i := by
  simp [Matrix.trace]
