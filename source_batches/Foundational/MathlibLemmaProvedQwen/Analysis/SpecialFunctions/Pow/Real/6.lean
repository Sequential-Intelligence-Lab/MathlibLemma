import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_mul_comm {x y z : ℝ} (hx : 0 ≤ x) :
    x ^ (y * z) = x ^ (z * y) := by
  rw [mul_comm y z]