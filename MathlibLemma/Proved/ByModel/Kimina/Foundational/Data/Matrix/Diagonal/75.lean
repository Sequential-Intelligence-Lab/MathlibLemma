import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diag_diagonal_update [DecidableEq n] [Zero α]
    (d : n → α) (i : n) (a : α) :
    Matrix.diag (Matrix.diagonal (Function.update d i a)) =
      Function.update d i a := by 
  funext j
  simp [Matrix.diag_apply, Matrix.diagonal_apply]