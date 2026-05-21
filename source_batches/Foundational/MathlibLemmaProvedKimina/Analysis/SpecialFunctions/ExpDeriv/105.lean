import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.exp_bound_sq' (x y : ℝ) (h : ‖y‖ ≤ 1) :
    ‖Real.exp (x + y)‖ ≤ Real.exp x * Real.exp 1 := by
  have h1 : -1 ≤ y ∧ y ≤ 1 := by
    norm_num [abs_le] at h ⊢
    tauto
  have h2 : Real.exp (x + y) = Real.exp x * Real.exp y := by
    rw [Real.exp_add]
  rw [h2]
  have hx_pos : 0 ≤ Real.exp x := by positivity
  have hy_pos : 0 ≤ Real.exp y := by positivity
  have h6 : ‖Real.exp x * Real.exp y‖ = Real.exp x * Real.exp y := by
    simp [abs_mul, hx_pos, hy_pos]
  rw [h6]
  have h3 : y ≤ 1 := by
    linarith [h1.right]
  have h4 : Real.exp y ≤ Real.exp (1 : ℝ) := by
    apply Real.exp_le_exp_of_le
    linarith
  have h5 : Real.exp x * Real.exp y ≤ Real.exp x * Real.exp 1 := by
    nlinarith [h4, hx_pos]
  linarith