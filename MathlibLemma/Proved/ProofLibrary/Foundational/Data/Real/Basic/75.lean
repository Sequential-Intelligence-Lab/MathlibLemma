import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.nonneg_of_sq_eq_self {x : ℝ} (h : x ^ 2 = x) : 0 ≤ x := by
  have h1 : x * (x - 1) = 0 := by
    linarith [h]
  cases' (mul_eq_zero.mp h1) with h2 h3
  · -- Case where x = 0
    have hx0 : x = 0 := by linarith
    rw [hx0]
    all_goals norm_num
  · -- Case where x - 1 = 0, hence x = 1
    have hx1 : x = 1 := by linarith
    rw [hx1]
    all_goals norm_num
