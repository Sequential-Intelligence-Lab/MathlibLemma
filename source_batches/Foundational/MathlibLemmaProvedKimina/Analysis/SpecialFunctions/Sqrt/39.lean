import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem sqrt_eq_iff_sq_eq_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt x = Real.sqrt y ↔ x = y := by
  constructor
  · -- Assume sqrt x = sqrt y, prove x = y
    intro h
    have h1 : Real.sqrt x ≥ 0 := Real.sqrt_nonneg x
    have h2 : Real.sqrt y ≥ 0 := Real.sqrt_nonneg y
    have h3 : Real.sqrt x = Real.sqrt y := h
    have h4 : (Real.sqrt x) ^ 2 = (Real.sqrt y) ^ 2 := by
      rw [h3]
    have h5 : (Real.sqrt x) ^ 2 = x := Real.sq_sqrt (show 0 ≤ x by linarith)
    have h6 : (Real.sqrt y) ^ 2 = y := Real.sq_sqrt (show 0 ≤ y by linarith)
    nlinarith
  · -- Assume x = y, prove sqrt x = sqrt y
    intro h
    have h7 : y = x := by linarith
    rw [show y = x by linarith]
    all_goals try simp