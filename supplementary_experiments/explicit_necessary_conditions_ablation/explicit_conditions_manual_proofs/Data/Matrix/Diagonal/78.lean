import Mathlib

lemma diag_submatrix'
    {m n : Type _} {α : Type _} [DecidableEq m] [DecidableEq n]
    (A : Matrix m m α) (e : n → m) :
    Matrix.diag (A.submatrix e e) = Matrix.diag A ∘ e := by
  simpa using Matrix.diag_submatrix A e
