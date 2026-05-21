import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_blockDiagonal_fin_two {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n R) :
    (Matrix.blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B)).det = A.det * B.det := by
  -- Use the property of determinants for block diagonal matrices
  rw [Matrix.det_blockDiagonal]
  -- Simplify the expression using the commutative property of multiplication
  <;> simp [mul_comm]
  -- Use the fact that the determinant of a block diagonal matrix is the product of the determinants of the diagonal blocks
  <;> rfl