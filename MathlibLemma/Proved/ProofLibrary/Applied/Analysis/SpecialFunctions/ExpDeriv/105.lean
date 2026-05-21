import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.exp_bound_sq' (x y : ℝ) (h : ‖y‖ ≤ 1) :
    ‖Real.exp (x + y)‖ ≤ Real.exp x * Real.exp 1 := by
  have h_y_le_one : y ≤ 1 := by
    have h₁ : |y| ≤ 1 := by exact_mod_cast h
    have h₂ : y ≤ 1 := by
      cases' abs_cases y with h₃ h₃ <;> linarith
    exact h₂
  
  have h_sum_le : x + y ≤ x + 1 := by
    linarith
  
  have h_exp_le : Real.exp (x + y) ≤ Real.exp (x + 1) := by
    apply Real.exp_le_exp.mpr
    linarith
  
  have h_exp_add : Real.exp (x + 1) = Real.exp x * Real.exp 1 := by
    rw [Real.exp_add]
    <;> ring_nf
    <;> simp [Real.exp_add]
    <;> ring_nf
  
  have h_norm_exp : ‖Real.exp (x + y)‖ = Real.exp (x + y) := by
    rw [Real.norm_eq_abs]
    rw [abs_of_nonneg (le_of_lt (Real.exp_pos (x + y)))]
  
  have h_main : ‖Real.exp (x + y)‖ ≤ Real.exp x * Real.exp 1 := by
    calc
      ‖Real.exp (x + y)‖ = Real.exp (x + y) := by rw [h_norm_exp]
      _ ≤ Real.exp (x + 1) := by exact h_exp_le
      _ = Real.exp x * Real.exp 1 := by rw [h_exp_add]
  
  exact h_main
