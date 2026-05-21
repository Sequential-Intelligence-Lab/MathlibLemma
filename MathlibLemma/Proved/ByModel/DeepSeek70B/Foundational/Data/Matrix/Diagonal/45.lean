import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_updateColumn_self
    [DecidableEq n] (A : Matrix n n α) (i : n) (c : n → α) :
    (A.updateCol i c).diag i = c i := by
  -- Simplify the expression using the definition of `updateCol` and `diag`
  simp [Matrix.updateCol, Matrix.diag]
  -- Use the `aesop` tactic to automatically solve the remaining goals
  <;> aesop