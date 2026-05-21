import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.rpow_strictAntiOn_Ioi {r : ℝ} (hr : r < 0) :
    StrictAntiOn (fun x : ℝ => x ^ r) (Set.Ioi 0) := by
  intro x hx y hy hxy
  have h1 : 0 < x := by
    simpa using hx
  have h2 : 0 < y := by
    simpa using hy
  have h3 : x < y := by
    simpa using hxy
  have h4 : x ^ r > y ^ r := by
    have h5 : x ^ r = Real.exp (r * Real.log x) := by
      rw [Real.rpow_def_of_pos h1]
      field_simp
      all_goals linarith
    have h6 : y ^ r = Real.exp (r * Real.log y) := by
      rw [Real.rpow_def_of_pos h2]
      field_simp
      all_goals linarith
    rw [h5, h6]
    have h7 : Real.log x < Real.log y := by
      apply Real.log_lt_log
      all_goals linarith
    have h8 : r * Real.log x > r * Real.log y := by
      nlinarith
    have h9 : Real.exp (r * Real.log x) > Real.exp (r * Real.log y) := by
      apply Real.exp_strictMono
      linarith
    linarith
  exact h4
