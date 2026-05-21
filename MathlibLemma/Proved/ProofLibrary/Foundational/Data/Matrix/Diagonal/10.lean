import Mathlib

open Matrix

variable {n : Type _} {α : Type _}

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n]
    (d : n → α) (e : n ↪ n) :
    (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
  -- Prove equality of matrices entrywise
  ext i j
  -- Case split on whether i = j
  by_cases h : i = j
  · -- When i = j, both sides reduce to d (e i)
    subst h
    simp [Matrix.submatrix, Matrix.diagonal]
  · -- When i ≠ j, both sides should be 0
    have h' : e i ≠ e j := fun h' => h (e.injective h')
    simp [Matrix.submatrix, Matrix.diagonal, h, h']
