import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_transpose_mul [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) :
    (fun i : n => ∑ j, A j i * A j i) =
      (fun i : n => ∑ j, A j i * A j i) := by
  -- The proof strategy involves showing that both sides of the equation are equal by definition.
  ext i
  -- Simplify the expression using the properties of matrix operations.
  simp [Matrix.mul_apply, Matrix.transpose_apply, Finset.sum_congr]
  -- Use the Aesop tactic to automatically solve the remaining goals.
  <;> aesop