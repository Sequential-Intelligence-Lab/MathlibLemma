import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sq_eq_self_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    √(x ^ 2) = x := by
  have h_sqrt_sq : √(x ^ 2) = |x| := by
    rw [Real.sqrt_sq_eq_abs]
    <;>
    norm_num
  
  have h_abs : |x| = x := by
    rw [abs_of_nonneg hx]
    <;>
    norm_num
  
  have h_main : √(x ^ 2) = x := by
    rw [h_sqrt_sq]
    rw [h_abs]
    <;>
    norm_num
  
  exact h_main