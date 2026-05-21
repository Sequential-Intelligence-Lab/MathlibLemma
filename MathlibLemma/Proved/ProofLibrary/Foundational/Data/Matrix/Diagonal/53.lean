import Mathlib

open Matrix
open scoped BigOperators

lemma diagonal_trace_eq_sum
    [Fintype n] [DecidableEq n] [CommSemiring α] (d : n → α) :
    Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i, d i := by
  simpa using
    (Matrix.trace_diagonal (d := d) :
      Matrix.trace (Matrix.diagonal d : Matrix n n α) = ∑ i, d i)
