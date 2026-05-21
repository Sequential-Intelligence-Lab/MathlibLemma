import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.normSq_mul' (K : Type*) [RCLike K] (z w : K) :
    RCLike.normSq (z * w) = RCLike.normSq z * RCLike.normSq w := by
  -- Use the property of the norm squared for the product of two elements
  rw [RCLike.normSq_mul]
  -- Simplify the expression using the commutativity of multiplication
  <;> simp [mul_comm]
  -- Use linear arithmetic to confirm the equality
  <;> linarith