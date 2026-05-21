import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem integral_cos_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
  have h : ∀ x : ℝ, Real.cos (x + Real.pi) = - Real.cos x := by
    intro x
    rw [Real.cos_add_pi]
  have h2 : ∫ x in a..b, Real.cos (x + Real.pi) = ∫ x in a..b, (- Real.cos x) := by
    apply intervalIntegral.integral_congr
    · -- Show the functions are equal on the interval
      intro x hx
      have h3 : Real.cos (x + Real.pi) = - Real.cos x := h x
      exact h3
  rw [h2]
  have h4 : ∫ x in a..b, (- Real.cos x) = - (∫ x in a..b, Real.cos x) := by
    simp [intervalIntegral.integral_neg]
  rw [h4]
  all_goals ring