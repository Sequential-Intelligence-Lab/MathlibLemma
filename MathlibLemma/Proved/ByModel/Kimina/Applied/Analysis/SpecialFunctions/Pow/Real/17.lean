import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_strictMonoOn_Ioi {r : ℝ} (hr : 0 < r) :
    StrictMonoOn (fun x : ℝ => x ^ r) (Set.Ioi 0) := by
  intro x hx y hy hxy
  have h1 : 0 < x := by
    simpa using hx
  have h2 : 0 < y := by
    simpa using hy
  have h3 : x < y := by
    simpa using hxy
  have h4 : x ^ r < y ^ r := by
    have h5 : Real.log x < Real.log y := by
      apply Real.log_lt_log
      all_goals linarith
    have h6 : r * Real.log x < r * Real.log y := by
      apply mul_lt_mul_of_pos_left
      linarith
      all_goals linarith
    have h7 : x ^ r = Real.exp (r * Real.log x) := by
      rw [Real.rpow_def_of_pos h1]
      field_simp
      all_goals nlinarith
    have h8 : y ^ r = Real.exp (r * Real.log y) := by
      rw [Real.rpow_def_of_pos h2]
      field_simp
      all_goals nlinarith
    have h9 : Real.exp (r * Real.log x) < Real.exp (r * Real.log y) := by
      apply Real.exp_strictMono
      linarith
    rw [h7, h8]
    linarith
  exact h4