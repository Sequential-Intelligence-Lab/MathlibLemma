import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem diag_comp_diag
  [DecidableEq n] [Zero α] (A : Matrix n n α) :
    Matrix.diag (Matrix.diagonal (Matrix.diag A : n → α)) =
      (Matrix.diag A : n → α) := by 
  funext i
  simp [Matrix.diag_apply, Matrix.diagonal_apply]