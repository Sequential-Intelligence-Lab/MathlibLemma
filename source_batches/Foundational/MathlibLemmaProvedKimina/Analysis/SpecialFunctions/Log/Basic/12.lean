import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_mul_ge_add_log_add_log {x y : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) :
    Real.log (x * y) ≥ Real.log x + Real.log y := by
  have h1 : x ≥ 1 := hx
  have h2 : y ≥ 1 := hy
  have hx_pos : x > 0 := by linarith
  have hy_pos : y > 0 := by linarith
  have h3 : Real.log (x * y) = Real.log x + Real.log y := by
    rw [Real.log_mul (by linarith) (by linarith)]
  rw [h3]
  all_goals try { linarith }