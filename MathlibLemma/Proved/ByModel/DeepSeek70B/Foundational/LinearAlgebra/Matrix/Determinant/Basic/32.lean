import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_transpose_map_polynomial
    {S} [CommRing S]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n S) :
    A.transpose.det = A.det := by
  -- Use the property that the determinant of the transpose is equal to the determinant of the original matrix.
  rw [Matrix.det_transpose]
  -- Simplify the expression using the fact that the ring is commutative and the transpose operation does not change the determinant.
  <;> simp [CommRing]
  -- Use the Aesop tactic to handle any remaining simplifications or logical steps.
  <;> aesop