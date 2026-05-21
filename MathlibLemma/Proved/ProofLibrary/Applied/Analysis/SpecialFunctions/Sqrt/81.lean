import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sub_sq (x y : ℝ) (hxy : y ≤ x) :
    √(x - y) ^ 2 = x - y := by
  have h_nonneg : 0 ≤ x - y := by
    linarith
  
  have h_main : √(x - y) ^ 2 = x - y := by
    rw [Real.sq_sqrt]
    <;> linarith
  
  exact h_main
