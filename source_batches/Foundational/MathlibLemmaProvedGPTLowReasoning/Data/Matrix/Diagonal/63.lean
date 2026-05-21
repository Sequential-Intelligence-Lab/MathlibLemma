import Mathlib

open Matrix

variable {α n : Type _}

lemma diagonal_transpose_eq_self [Zero α] [Fintype n] [DecidableEq n] (d : n → α) :
    (Matrix.diagonal d)ᵀ = Matrix.diagonal d := by
  classical
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [Matrix.transpose_apply, Matrix.diagonal_apply]
  · have hji : j ≠ i := by
      intro h
      exact hij h.symm
    simp [Matrix.transpose_apply, Matrix.diagonal_apply, hij, hji]