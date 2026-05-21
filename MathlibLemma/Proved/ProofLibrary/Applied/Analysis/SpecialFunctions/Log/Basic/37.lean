import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_div_ge_log (x : ℝ) {y : ℝ} (hy : 1 ≤ y) (hx : 0 < x) :
    Real.log (x / y) ≥ Real.log x - Real.log y := by
  have h_y_pos : 0 < y := by
    have h₁ : (0 : ℝ) < 1 := by norm_num
    have h₂ : (0 : ℝ) < y := by linarith
    exact h₂
  
  have h_main : Real.log (x / y) = Real.log x - Real.log y := by
    have h₁ : Real.log (x / y) = Real.log x - Real.log y := by
      rw [Real.log_div (by positivity) (by positivity)]
      <;>
      ring
    exact h₁
  
  have h_final : Real.log (x / y) ≥ Real.log x - Real.log y := by
    rw [h_main]
    <;>
    linarith
  
  exact h_final
