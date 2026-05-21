import Mathlib

lemma diagonal_transpose_eq_self_fix
    {α : Type _} {n : Type _} [DecidableEq n] [Zero α] (d : n → α) :
    Matrix.transpose (Matrix.diagonal d) = Matrix.diagonal d := by
  ext i j
  by_cases hij : i = j
  · subst hij
    simp
  · have hji : j ≠ i := by
      intro h
      apply hij
      exact h.symm
    simp [Matrix.transpose_apply, Matrix.diagonal_apply_ne _ hij, Matrix.diagonal_apply_ne _ hji]
