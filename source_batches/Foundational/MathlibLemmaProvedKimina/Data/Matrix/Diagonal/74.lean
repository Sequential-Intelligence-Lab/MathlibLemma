import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat
open Matrix

theorem diag_diagonal_submatrix [Zero α] [DecidableEq m] (d : m → α) (e : n → m) :
    Matrix.diag ((Matrix.diagonal d).submatrix e e) = d ∘ e := by
  funext k
  simp [Matrix.diag_apply, Matrix.submatrix_apply, Matrix.diagonal_apply]