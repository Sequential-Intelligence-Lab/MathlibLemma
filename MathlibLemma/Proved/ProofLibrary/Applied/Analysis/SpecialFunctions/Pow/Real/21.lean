import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_le_rpow_of_ge_one {x y z : ℝ}
    (hx : 1 ≤ x) (hxy : y ≤ z) :
    x ^ y ≤ x ^ z := by
  by_cases h : x > 1
  · -- Case x > 1
    apply Real.rpow_le_rpow_of_exponent_le
    all_goals linarith
  · -- Case x ≤ 1
    have hx1 : x = 1 := by linarith
    rw [hx1]
    have h1 : (1 : ℝ) ^ y = 1 := by
      simp
    have h2 : (1 : ℝ) ^ z = 1 := by
      simp
    rw [h1, h2]
    all_goals linarith
