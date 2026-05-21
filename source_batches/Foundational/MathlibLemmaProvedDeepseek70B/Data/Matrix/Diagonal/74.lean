import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_submatrix [Zero α] [DecidableEq m] (d : m → α) (e : n → m) :
    Matrix.diag ((Matrix.diagonal d).submatrix e e) = d ∘ e := by
  ext i
  -- For each index i in n, we need to show that the diagonal entry of the submatrix is d(e(i))
  rw [Matrix.diag_apply]
  -- Rewrite the diagonal entry using the definition of the diagonal matrix
  rw [Matrix.submatrix_apply]
  -- Rewrite the submatrix entry using the definition of the submatrix
  simp [Matrix.diagonal_apply]
  -- Simplify the expression using the definition of the diagonal matrix
  <;> aesop