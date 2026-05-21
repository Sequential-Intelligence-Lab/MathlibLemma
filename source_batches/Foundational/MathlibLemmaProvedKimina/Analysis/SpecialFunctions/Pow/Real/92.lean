import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_inv_mul_rpow' {x : ℝ} (hx : 0 < x) (y : ℝ) :
    x ^ (-y) * x ^ y = 1 := by
  have h1 : x ^ (-y) * x ^ y = x ^ (-y + y : ℝ) := by
    rw [← Real.rpow_add]
    ring_nf
    all_goals linarith
  have h2 : -y + y = (0 : ℝ) := by
    ring
  rw [h1]
  rw [h2]
  simp [pow_zero, hx.ne']