import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_blockId
    {R : Type*} [CommRing R]
    {m n : ℕ} :
    Matrix.trace (1 : Matrix (Fin (m + n)) (Fin (m + n)) R) =
      (m + n : R) := by
  -- Use the property that the trace of the identity matrix is the sum of the sizes of the blocks
  rw [Matrix.trace_one]
  -- Simplify the expression to show that the trace is indeed the sum of the block sizes
  simp
  -- Use the ring properties to ensure the expression is in the correct form
  <;> ring