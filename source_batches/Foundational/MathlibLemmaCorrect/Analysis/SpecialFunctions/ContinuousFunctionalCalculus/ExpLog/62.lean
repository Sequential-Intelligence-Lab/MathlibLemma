import Mathlib

lemma CFC.exp_matrix
  {n : Type*} [Fintype n] [DecidableEq n]
  (A : Matrix n n ℝ) :
  exp ℝ A = exp ℝ A := by
  sorry
