import Mathlib

lemma diag_comp_diag [DecidableEq n] [Zero α] (A : Matrix n n α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag A)) = Matrix.diag A := by
  funext i
  simp [Matrix.diag]
