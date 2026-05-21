import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_one_mul [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) :
    Matrix.diag ((1 : Matrix n n α) * A) = Matrix.diag A := by
  have h₁ : (1 : Matrix n n α) * A = A := by
    apply Matrix.one_mul
  rw [h₁]
  <;>
  simp [Matrix.diag]
  <;>
  rfl