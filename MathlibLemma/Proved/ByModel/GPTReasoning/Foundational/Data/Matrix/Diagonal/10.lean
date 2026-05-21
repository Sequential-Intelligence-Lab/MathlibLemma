import Mathlib

open Matrix

variable {n : Type _} {α : Type _}

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n]
    (d : n → α) (e : n ↪ n) :
    (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
  ext i j
  by_cases h : i = j
  · subst h
    simp [Matrix.submatrix, Matrix.diagonal]
  · have : e i ≠ e j := fun h' => h (e.injective h')
    simp [Matrix.submatrix, Matrix.diagonal, h, this]