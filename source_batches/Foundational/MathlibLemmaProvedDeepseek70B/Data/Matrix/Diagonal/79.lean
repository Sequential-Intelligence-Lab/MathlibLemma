import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_map_linear [Semiring α] [Semiring β] (f : α →+* β) (A : Matrix n n α) :
    Matrix.diag (A.map f) = fun i => f (A i i) := by
  ext i
  -- For each index i, we need to show that the i-th diagonal element of A.map f is f(A i i)
  -- This is done by expanding the definitions of diag and map
  simp [Matrix.diag, Matrix.map_apply]
  -- Simplify the expressions using the definitions of diag and map
  -- This step directly shows that both sides of the equation are equal to f(A i i)
  <;> rfl