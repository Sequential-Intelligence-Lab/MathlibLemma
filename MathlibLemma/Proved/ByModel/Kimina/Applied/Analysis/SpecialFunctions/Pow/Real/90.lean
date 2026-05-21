import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.rpow_log_rpow' (x y : ℝ) (hx : 0 < x) (hy : y ≠ 0) :
    (x ^ y) ^ (y⁻¹) = x := by
  have h1 : x ^ y > 0 := by positivity
  have h2 : (x ^ y) ^ (y⁻¹) = x ^ (y * (y⁻¹)) := by
    rw [← Real.rpow_mul]
    all_goals
      try {
        have h1' : x ^ y > 0 := h1
        have hx2 : 0 ≤ x ^ y := by linarith
        all_goals try linarith
      }
    all_goals
      try {
        left
        have h3 : y * (y⁻¹) = 1 := by
          field_simp [show y ≠ 0 by assumption]
        rw [h3]
        constructor
        · -- Show -1 ≤ (1 : ℝ)
          norm_num
        · -- Show (1 : ℝ) ≤ 1
          norm_num
      }
  have h3 : y * (y⁻¹) = 1 := by
    field_simp [show y ≠ 0 by assumption]
  rw [h2, h3]
  all_goals
    simp