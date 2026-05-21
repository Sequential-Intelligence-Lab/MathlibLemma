import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

open Matrix

variable {n : Type _} {α : Type _}

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n]
    (d : n → α) (e : n ↪ n) :
    (Matrix.diagonal d).submatrix e e = Matrix.diagonal (d ∘ e) := by
  ext i j
  by_cases hij : i = j
  · simp [hij, Matrix.submatrix_apply, Matrix.diagonal_apply]
  · have : e i ≠ e j := by
      intro eq; exact hij (e.injective.eq_iff.1 eq)
    simp [this, Matrix.submatrix_apply, Matrix.diagonal_apply, hij]