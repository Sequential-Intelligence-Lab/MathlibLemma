import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_log_rpow (x y : ℝ) (hx : 0 < x) (hy : y ≠ 0) :
    (x ^ y) ^ (1 / y) = x := by
  have h1 : (x ^ y) ^ (1 / y) = Real.exp ((1 / y) * Real.log (x ^ y)) := by
    rw [Real.rpow_def_of_pos]
    field_simp
    all_goals positivity
  have h2 : Real.log (x ^ y) = y * Real.log x := by
    rw [Real.log_rpow]
    all_goals linarith
  rw [h1, h2]
  have h3 : (1 / y) * (y * Real.log x) = Real.log x := by
    have h4 : y ≠ 0 := hy
    field_simp [h4]
    all_goals ring
  rw [h3]
  have h4 : Real.exp (Real.log x) = x := by
    rw [Real.exp_log]
    all_goals linarith
  rw [h4]