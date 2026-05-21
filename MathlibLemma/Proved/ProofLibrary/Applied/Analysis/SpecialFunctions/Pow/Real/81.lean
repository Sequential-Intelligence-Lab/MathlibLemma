import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_sub_add {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y - z) * x ^ z = x ^ y := by
  have h_main : x ^ (y - z) * x ^ z = x ^ ((y - z) + z) := by
    rw [← Real.rpow_add hx]
    <;> ring_nf
    <;>
    simp_all [Real.rpow_add]
    <;>
    linarith
  
  have h_simplify : (y - z : ℝ) + z = y := by
    ring_nf
    <;>
    linarith
  
  have h_final : x ^ (y - z) * x ^ z = x ^ y := by
    rw [h_main]
    rw [h_simplify]
    <;>
    simp_all [Real.rpow_add]
    <;>
    linarith
  
  exact h_final
