import Mathlib

open Matrix

lemma trace_eq_sum_diag'
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, Matrix.diag A i := by
  -- Unfold both `Matrix.trace` and `Matrix.diag`
  -- `Matrix.trace A` is defined as `∑ i, A i i`
  -- `Matrix.diag A i` is defined as `A i i`
  simpa [Matrix.trace, Matrix.diag]

lemma trace_eq_sum_diag''
  [Semiring α] [Fintype n] (A : Matrix n n α) :
  Matrix.trace A = ∑ i, A i i := by
  -- Unfold `Matrix.trace`
  simpa [Matrix.trace]