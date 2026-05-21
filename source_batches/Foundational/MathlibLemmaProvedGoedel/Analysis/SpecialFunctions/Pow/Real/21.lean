import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_le_rpow_of_ge_one {x y z : ℝ}
    (hx : 1 ≤ x) (hxy : y ≤ z) :
    x ^ y ≤ x ^ z := by
  have h_case_one : x = 1 → x ^ y ≤ x ^ z := by
    intro hx1
    have h1 : x ^ y = 1 := by
      rw [hx1]
      norm_num
      <;>
      simp [Real.one_rpow]
    have h2 : x ^ z = 1 := by
      rw [hx1]
      norm_num
      <;>
      simp [Real.one_rpow]
    linarith
  
  have h_case_gt_one : x > 1 → x ^ y ≤ x ^ z := by
    intro hx_gt_one
    have h_log_pos : Real.log x > 0 := Real.log_pos hx_gt_one
    have h_mul_le : y * Real.log x ≤ z * Real.log x := by
      -- Since log x > 0, multiplying both sides of y ≤ z by log x preserves the inequality
      have h : y ≤ z := hxy
      have h2 : 0 < Real.log x := h_log_pos
      nlinarith
    -- Using the fact that exp is monotonically increasing, we get the desired inequality
    have h_exp_le : Real.exp (y * Real.log x) ≤ Real.exp (z * Real.log x) := Real.exp_le_exp.mpr h_mul_le
    -- Since x > 1, we can use the property of real powers to conclude the proof
    have h_rpow_def : x ^ y = Real.exp (y * Real.log x) := by
      rw [Real.rpow_def_of_pos (by linarith)]
      <;> ring_nf
    have h_rpow_def_z : x ^ z = Real.exp (z * Real.log x) := by
      rw [Real.rpow_def_of_pos (by linarith)]
      <;> ring_nf
    rw [h_rpow_def, h_rpow_def_z]
    exact h_exp_le
  
  have h_main : x ^ y ≤ x ^ z := by
    by_cases hx1 : x = 1
    · -- Case x = 1
      exact h_case_one hx1
    · -- Case x > 1
      have hx_gt_one : x > 1 := by
        -- Since x ≠ 1 and 1 ≤ x, we have x > 1
        have h : x ≠ 1 := hx1
        have h2 : 1 ≤ x := hx
        contrapose! h
        linarith
      exact h_case_gt_one hx_gt_one
  
  exact h_main