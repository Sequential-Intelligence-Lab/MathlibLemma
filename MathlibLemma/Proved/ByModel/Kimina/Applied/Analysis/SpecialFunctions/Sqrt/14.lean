import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma sqrt_eq_iff_sq_eq_abs {x y : ℝ} (hx : 0 ≤ x) :
    √x = |y| ↔ x = y ^ 2 := by
  constructor
  · -- Assume √x = |y|, prove x = y^2
    intro h
    have h1 : (√x) ^ 2 = |y| ^ 2 := by
      rw [h]
    have h2 : (√x) ^ 2 = x := by
      rw [Real.sq_sqrt]
      linarith
    have h3 : |y| ^ 2 = y ^ 2 := by
      simp [abs_pow]
    rw [h2, h3] at h1
    linarith
  · -- Assume x = y^2, prove √x = |y|
    intro h
    have h1 : x = y ^ 2 := h
    have h2 : √x = √(y ^ 2) := by
      rw [show x = y ^ 2 by linarith]
    have h3 : √(y ^ 2) = |y| := by
      rw [Real.sqrt_sq_eq_abs]
    rw [h2, h3]