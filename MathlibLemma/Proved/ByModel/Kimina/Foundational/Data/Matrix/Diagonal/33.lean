import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem diagonal_isDiag [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsDiag (Matrix.diagonal d : Matrix n n α) := by 
  unfold Matrix.IsDiag
  intro i j h
  simp [Matrix.diagonal_apply, h]