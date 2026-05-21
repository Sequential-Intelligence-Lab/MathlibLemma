import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.sqrt_eq_rpow_two_inv (x : ℝ) (hx : 0 ≤ x) : √x = x ^ (2⁻¹ : ℝ) := by
  have h1 : √x = x ^ (1 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow]
  rw [h1]
  have h2 : (1 / 2 : ℝ) = (2 : ℝ)⁻¹ := by norm_num
  rw [h2]