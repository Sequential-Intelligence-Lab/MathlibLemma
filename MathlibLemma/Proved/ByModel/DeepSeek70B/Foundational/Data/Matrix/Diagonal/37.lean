import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_comp_diag
  [DecidableEq n] [Zero α] (A : Matrix n n α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) =
      (Matrix.diag A : n → α) := by
  ext i
  -- For each index i, we need to show that the i-th element of the diagonal of the diagonal matrix is equal to the i-th diagonal element of A.
  simp [Matrix.diag, Matrix.diagonal]
  -- Simplify the expressions using the definitions of diag and diagonal.
  -- Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) i = (Matrix.diagonal (Matrix.diag A : n → α)) i
  -- (Matrix.diag A : n → α) i = A i i
  <;> aesop