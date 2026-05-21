import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_lt_rpow_of_lt_one {x y z : ℝ}
    (hx₀ : 0 < x) (hx₁ : x < 1) (hyz : y < z) :
    x ^ z < x ^ y := by
  have h1 : x ^ y = Real.exp (y * Real.log x) := by
    rw [Real.rpow_def_of_pos hx₀]
    field_simp
    all_goals linarith
  have h2 : x ^ z = Real.exp (z * Real.log x) := by
    rw [Real.rpow_def_of_pos hx₀]
    field_simp
    all_goals linarith
  rw [h1, h2]
  have h3 : Real.log x < 0 := by
    have h4 : Real.log x < Real.log (1 : ℝ) := by
      apply Real.log_lt_log
      all_goals linarith
    have h5 : Real.log (1 : ℝ) = 0 := Real.log_one
    linarith
  have h6 : z * Real.log x < y * Real.log x := by
    nlinarith [h3, hyz]
  have h7 : Real.exp (z * Real.log x) < Real.exp (y * Real.log x) := by
    apply Real.exp_strictMono
    linarith [h6]
  linarith