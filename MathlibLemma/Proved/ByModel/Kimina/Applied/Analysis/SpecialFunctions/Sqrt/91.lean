import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem sqrt_sup_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(max x y) = max (√x) (√y) := by
  by_cases h : x ≤ y
  · -- If x ≤ y, then max x y = y
    have h1 : max x y = y := by
      apply max_eq_right
      linarith
    have h2 : √(max x y) = √y := by
      rw [h1]
    have h3 : √x ≤ √y := by
      apply Real.sqrt_le_sqrt
      linarith
    have h4 : max (√x) (√y) = √y := by
      apply max_eq_right
      linarith
    rw [h2, h4]
  · -- If y < x, then max x y = x
    have h1 : max x y = x := by
      apply max_eq_left
      linarith
    have h2 : √(max x y) = √x := by
      rw [h1]
    have h3 : √y ≤ √x := by
      apply Real.sqrt_le_sqrt
      linarith
    have h4 : max (√x) (√y) = √x := by
      apply max_eq_left
      linarith
    rw [h2, h4]