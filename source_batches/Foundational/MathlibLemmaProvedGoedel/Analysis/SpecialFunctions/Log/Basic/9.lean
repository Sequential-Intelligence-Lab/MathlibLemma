import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_le_log_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x ≤ y) (hx₀ : x ≠ 0) (hy₀ : y ≠ 0) :
    Real.log x ≤ Real.log y := by
  have hx_pos : 0 < x := by
    by_contra h
    -- If x is not positive, then x ≤ 0
    have h₁ : x ≤ 0 := by linarith
    -- Since x ≥ 0, we have x = 0
    have h₂ : x = 0 := by linarith
    -- This contradicts the assumption that x ≠ 0
    contradiction
  
  have hy_pos : 0 < y := by
    by_contra h
    -- If y is not positive, then y ≤ 0
    have h₁ : y ≤ 0 := by linarith
    -- Since y ≥ 0, we have y = 0
    have h₂ : y = 0 := by linarith
    -- This contradicts the assumption that y ≠ 0
    contradiction
  
  have h_main : Real.log x ≤ Real.log y := by
    -- Use the property of the logarithm function that if 0 < x ≤ y, then log x ≤ log y
    have h₁ : Real.log x ≤ Real.log y := Real.log_le_log (by positivity) hxy
    exact h₁
  
  exact h_main