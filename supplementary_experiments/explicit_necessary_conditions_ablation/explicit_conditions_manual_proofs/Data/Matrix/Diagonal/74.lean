import Mathlib

lemma diag_diagonal_submatrix [DecidableEq m] [Zero α] (d : m → α) (e : n → m) :
    Matrix.diag ((Matrix.diagonal d).submatrix e e) = d ∘ e := by
  simpa using Matrix.diag_submatrix (Matrix.diagonal d) e
