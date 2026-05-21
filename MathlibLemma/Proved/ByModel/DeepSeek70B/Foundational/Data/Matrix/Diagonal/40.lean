import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_map_ringHom [Semiring α] [Semiring β]
    (f : α →+* β) (A : Matrix n n α) :
    Matrix.diag (Matrix.map A f) = fun i => f (Matrix.diag A i) := by
  ext i
  simp [Matrix.diag, Matrix.map_apply, f.map_mul, f.map_add]
  -- Simplify the expression using the properties of the ring homomorphism f.
  -- This step uses the fact that f preserves addition and multiplication.
  <;> rfl