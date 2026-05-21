import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_eq_iff_eq_log {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x ^ z = y ↔ z * log x = log y := by
  constructor
  · -- Assume x ^ z = y, prove z * log x = log y
    intro h_eq
    have h1 : log (x ^ z) = log y := by
      rw [show x ^ z = y by linarith]
    have h2 : log (x ^ z) = z * log x := by
      rw [log_rpow]
      all_goals linarith
    rw [h2] at h1
    linarith
  · -- Assume z * log x = log y, prove x ^ z = y
    intro h_eq
    have h3 : x ^ z = y := by
      have h4 : x ^ z = Real.exp (z * log x) := by
        rw [Real.rpow_def_of_pos hx]
        field_simp
        all_goals try linarith
      have h5 : Real.exp (z * log x) = Real.exp (log y) := by
        have h6 : z * log x = log y := by linarith
        rw [h6]
      have h7 : Real.exp (log y) = y := by
        rw [Real.exp_log]
        all_goals linarith
      have h8 : Real.exp (z * log x) = y := by
        calc
          Real.exp (z * log x) = Real.exp (log y) := by rw [h5]
          _ = y := by linarith [h7]
      calc
        x ^ z = Real.exp (z * log x) := by linarith [h4]
        _ = y := by linarith [h8]
    linarith
