import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma cauchy_max (x y : ℝ) :
    Real.cauchy (max x y) = if h : x ≤ y then Real.cauchy y else Real.cauchy x := by
  have h_main : Real.cauchy (max x y) = if h : x ≤ y then Real.cauchy y else Real.cauchy x := by
    split_ifs with h
    · -- Case: x ≤ y
      have h₁ : max x y = y := by
        apply max_eq_right
        exact h
      rw [h₁]
    · -- Case: ¬(x ≤ y)
      have h₁ : max x y = x := by
        have h₂ : x > y := by
          by_contra h₃
          -- If x ≤ y, then we have a contradiction with the assumption ¬(x ≤ y)
          have h₄ : x ≤ y := by linarith
          contradiction
        apply max_eq_left
        linarith
      rw [h₁]
  exact h_main