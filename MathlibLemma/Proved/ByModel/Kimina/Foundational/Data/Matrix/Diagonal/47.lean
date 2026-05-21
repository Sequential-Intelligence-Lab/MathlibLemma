import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diag_diagonal_eq_map [DecidableEq n] [Zero α] {d : n → α} :
    Matrix.diag (Matrix.diagonal d) = d := by 
  funext i
  simp [Matrix.diag_apply, Matrix.diagonal_apply]
  all_goals
    split_ifs <;> try simp