import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_zero_eq [Zero α] (i : n) :
    Matrix.diag (0 : Matrix n n α) i = 0 := by
  -- Simplify the expression using the definition of the diagonal of a matrix and properties of the zero matrix.
  simp [Matrix.diag, Matrix.zero_apply]
  -- Use the Aesop tactic to automatically solve the remaining goals.
  <;> aesop