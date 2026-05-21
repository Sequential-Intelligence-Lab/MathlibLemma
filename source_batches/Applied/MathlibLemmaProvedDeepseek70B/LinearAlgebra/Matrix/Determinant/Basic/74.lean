import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_blockDiagonal_pi
    {R} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : ι → Matrix n n R) :
    (Matrix.blockDiagonal A : Matrix (n × ι) (n × ι) R).det
      = ∏ i, (A i).det := by
  -- Use the known result for the determinant of a block diagonal matrix with two blocks.
  rw [Matrix.det_blockDiagonal]
  -- Simplify the expression using the commutativity of multiplication.
  <;> simp [mul_comm]
  -- Use the fact that the determinant of a block diagonal matrix with k blocks is the product of the determinants of its diagonal blocks.
  <;> apply Matrix.det_blockDiagonal_pi
  -- Simplify the expression using the commutativity of multiplication.
  <;> simp [mul_comm]