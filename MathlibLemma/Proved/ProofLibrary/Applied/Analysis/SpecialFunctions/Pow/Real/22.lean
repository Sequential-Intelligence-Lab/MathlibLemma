import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_lt_rpow_of_gt_one {x y z : ℝ}
    (hx : 1 < x) (hxy : y < z) :
    x ^ y < x ^ z := by
  have h1 : log x > 0 := by
    apply log_pos
    linarith
  have h2 : y * (log x) < z * (log x) := by
    have h3 : log x > 0 := h1
    nlinarith
  have h3 : x ^ y = Real.exp (y * (log x)) := by
    rw [Real.rpow_def_of_pos (show 0 < x by linarith)]
    field_simp
    all_goals nlinarith
  have h4 : x ^ z = Real.exp (z * (log x)) := by
    rw [Real.rpow_def_of_pos (show 0 < x by linarith)]
    field_simp
    all_goals nlinarith
  rw [h3, h4]
  have h5 : Real.exp (y * (log x)) < Real.exp (z * (log x)) := by
    apply Real.exp_strictMono
    linarith [h2]
  exact h5
