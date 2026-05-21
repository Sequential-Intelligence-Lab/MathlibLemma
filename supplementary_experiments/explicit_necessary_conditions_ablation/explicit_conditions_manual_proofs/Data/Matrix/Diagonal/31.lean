import Mathlib

lemma diag_scalar_fix' {α} {n : Type _} [DecidableEq n] [Fintype n] [Semiring α] (a : α) :
    Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
  funext i
  simp [Matrix.scalar, Matrix.diag]
