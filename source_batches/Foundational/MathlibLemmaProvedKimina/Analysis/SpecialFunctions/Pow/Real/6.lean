import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_mul_comm {x y z : ℝ} (hx : 0 ≤ x) :
    x ^ (y * z) = x ^ (z * y) := by
  have h1 : y * z = z * y := by 
    ring
  rw [h1]