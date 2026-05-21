import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_mul_le_add_log_add_log {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x * y) ≤ Real.log x + Real.log y := by
  have h1 : Real.log (x * y) = Real.log x + Real.log y := by
    rw [Real.log_mul (by linarith) (by linarith)]
  rw [h1]
  all_goals linarith