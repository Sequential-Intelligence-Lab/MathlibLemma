import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_sub_right [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
  -- Use the distributive property of the dot product over vector subtraction
  simp [Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  -- Simplify the expression using the properties of the dot product
  <;> simp [Finset.sum_sub_distrib]
  -- Use the ring properties to rearrange the terms
  <;> ring
  -- Simplify the expression further using the properties of the dot product
  <;> simp [Finset.sum_sub_distrib]
  -- Use the ring properties to finalize the rearrangement
  <;> ring