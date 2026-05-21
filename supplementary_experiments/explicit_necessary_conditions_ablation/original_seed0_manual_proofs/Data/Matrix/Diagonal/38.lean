import Mathlib

open Matrix

lemma diag_submatrix_diagonal
    {α m l : Type _} [Zero α] [DecidableEq m] [DecidableEq l]
    (d : m → α) (e : l → m)
    (he : Function.Injective e) :
    Matrix.diag ((diagonal d).submatrix e e) = d ∘ e := by
  simpa using (Matrix.diag_submatrix (Matrix.diagonal d) e)
