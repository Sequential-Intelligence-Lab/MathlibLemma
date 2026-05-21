import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_inv_two (x : ℝ) (hx : 0 ≤ x) : x ^ (2⁻¹ : ℝ) = √x := by
  have h1 : x ^ (2⁻¹ : ℝ) = x ^ (1 / 2 : ℝ) := by
    norm_num
  rw [h1]
  have h2 : x ^ (1 / 2 : ℝ) = Real.sqrt x := by
    rw [Real.sqrt_eq_rpow]
  rw [h2]
  all_goals
    try simp