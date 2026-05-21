import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_smul_eq [SMul R α] (r : R) (A : Matrix n n α) (i : n) :
    Matrix.diag (r • A) i = r • A i i := by
  -- Simplify the expression using the definition of the diagonal of a matrix and properties of scalar multiplication.
  simp [Matrix.diag, Matrix.smul_apply]
  -- Use the ring properties to confirm the equality.
  <;> ring