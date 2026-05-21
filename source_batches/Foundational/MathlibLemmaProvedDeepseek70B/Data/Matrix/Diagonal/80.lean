import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_add_eq [Add α] [Zero α]
    (A B : Matrix n n α) (i : n) :
    Matrix.diag (A + B) i = A i i + B i i := by
  -- By the definition of diag(M), the i-th element of diag(A + B) is (A + B)_{i,i}.
  -- By the definition of matrix addition, (A + B)_{i,i} = A_{i,i} + B_{i,i}.
  -- Combining these, we get diag(A + B)_i = A_{i,i} + B_{i,i}.
  simp [Matrix.diag_apply, Matrix.add_apply]
  -- The simp tactic simplifies the expression using the definitions of diag and matrix addition.
  -- This directly yields the desired result.
  <;> rfl