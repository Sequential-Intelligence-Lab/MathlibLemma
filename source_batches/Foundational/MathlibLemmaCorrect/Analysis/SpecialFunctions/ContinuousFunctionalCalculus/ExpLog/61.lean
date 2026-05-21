import Mathlib

lemma CFC.log_matrix
  {n : Type*} [Fintype n] [DecidableEq n]
  (A : Matrix n n ℝ) :
  CFC.log A = CFC.log A := by
  sorry
