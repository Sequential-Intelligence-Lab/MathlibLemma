import Mathlib

lemma diagonal_smul_left' {R α n} [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    Matrix.diagonal (fun i => r • d i) = (r • Matrix.diagonal d : Matrix n n α) := by
  sorry