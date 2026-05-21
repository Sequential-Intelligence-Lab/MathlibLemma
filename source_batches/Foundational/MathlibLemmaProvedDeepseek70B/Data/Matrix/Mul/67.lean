import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_one_right [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    v ⬝ᵥ (fun _ => (1 : α)) = ∑ i, v i := by
  -- Use the definition of the dot product and properties of the sum
  simp [Fintype.sum_apply, dotProduct]
  -- Simplify the expression using the fact that 1 * v_i = v_i
  <;> simp [mul_one]
  -- Combine the terms to get the final result
  <;> simp_all