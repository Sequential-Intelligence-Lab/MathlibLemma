import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_div_ge_log (x : ℝ) {y : ℝ} (hy : 1 ≤ y) (hx : 0 < x) :
    Real.log (x / y) ≥ Real.log x - Real.log y := by
  have h1 : y > 0 := by linarith
  have h2 : x / y > 0 := by positivity
  have h3 : Real.log (x / y) = Real.log x - Real.log y := by
    rw [Real.log_div (by linarith) (by linarith)]
  rw [h3]
  all_goals linarith