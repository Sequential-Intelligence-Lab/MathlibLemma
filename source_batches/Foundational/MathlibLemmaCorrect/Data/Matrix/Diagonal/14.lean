import Mathlib

lemma diagonal_diag [Zero α] [DecidableEq n] (M : Matrix n n α) :
    diagonal (diag M) = Matrix.diagonal (diag M) := by
  sorry
