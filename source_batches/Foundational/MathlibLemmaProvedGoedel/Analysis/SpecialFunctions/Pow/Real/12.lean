import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_abs_self {x y : ℝ} (hx : 0 ≤ x) :
    |x| ^ y = x ^ y := by
  have h_abs : |x| = x := by
    rw [abs_of_nonneg hx]
    <;>
    simp [hx]
  
  have h_main : |x| ^ y = x ^ y := by
    rw [h_abs]
    <;>
    simp [hx]
    <;>
    norm_num
    <;>
    linarith
  
  apply h_main