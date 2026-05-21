import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_eq_map [DecidableEq n] [Zero α] {d : n → α} :
    Matrix.diag (Matrix.diagonal d) = d := by
  ext i
  -- For each index i, we need to show that the i-th element of the diagonal of the diagonal matrix is equal to the i-th element of the original diagonal.
  simp [Matrix.diag_apply, Matrix.diagonal_apply]
  -- Simplify the expressions using the definitions of diag and diagonal.
  -- Matrix.diag_apply states that the (i, i)-th element of the diagonal matrix is the i-th element of the list.
  -- Matrix.diagonal_apply states that the i-th element of the diagonal is the (i, i)-th element of the matrix.
  -- Together, these simplify the expression to show that the i-th element of the diagonal of the diagonal matrix is indeed the i-th element of the original diagonal.
  <;> aesop