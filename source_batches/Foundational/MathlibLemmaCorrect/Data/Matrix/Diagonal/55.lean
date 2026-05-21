import Mathlib

lemma trace_eq_sum_diag' [Semiring α] (A : Matrix n n α) :
    Matrix.trace A = ∑ i, diag A i := by
  sorry
