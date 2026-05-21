import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diag_comp_diagonal [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.diag (Matrix.diagonal d) = d := by 
  funext i
  simp [Matrix.diag_apply, Matrix.diagonal_apply]