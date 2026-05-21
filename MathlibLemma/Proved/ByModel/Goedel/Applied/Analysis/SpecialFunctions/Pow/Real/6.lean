import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_mul_comm {x y z : ℝ} (hx : 0 ≤ x) :
    x ^ (y * z) = x ^ (z * y) := by
  have h_mul_comm : y * z = z * y := by
    ring
    <;>
    linarith
  
  have h_main : x ^ (y * z) = x ^ (z * y) := by
    rw [h_mul_comm]
    <;>
    simp_all [Real.rpow_def_of_nonneg]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  exact h_main