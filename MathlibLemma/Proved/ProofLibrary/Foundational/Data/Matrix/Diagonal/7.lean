import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_eq_scalar
    {n : Type _} {α : Type _}
    [Semiring α] [DecidableEq n] [Fintype n] (a : α) :
    Matrix.diagonal (fun _ : n => a) = Matrix.scalar n a := by
  have h_main : Matrix.diagonal (fun _ : n => a) = Matrix.scalar n a := by
    ext i j
    simp [Matrix.diagonal, Matrix.scalar, Matrix.one_apply, mul_comm]
    <;>
    by_cases h : i = j <;>
    simp [h] <;>
    aesop
  exact h_main
