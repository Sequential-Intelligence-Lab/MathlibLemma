import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem sqrt_monotone :
    Monotone Real.sqrt := by
  intro x y hxy
  have h1 : Real.sqrt x ≤ Real.sqrt y := by
    by_cases hx : x ≥ 0
    · -- If x ≥ 0, then sqrt x is defined
      by_cases hy : y ≥ 0
      · -- If y ≥ 0, then sqrt y is defined
        have h2 : Real.sqrt x ≤ Real.sqrt y := by
          apply Real.sqrt_le_sqrt
          linarith
        exact h2
      · -- If y < 0, but x ≤ y and x ≥ 0
        have h4 : y ≥ 0 := by linarith
        linarith
    · -- If x < 0
      have h5 : Real.sqrt x = 0 := by
        rw [Real.sqrt_eq_zero']
        nlinarith
      by_cases hy : y ≥ 0
      · -- If y ≥ 0
        have h6 : Real.sqrt y ≥ 0 := by positivity
        have h7 : Real.sqrt x ≤ Real.sqrt y := by
          rw [h5]
          all_goals nlinarith
        exact h7
      · -- If y < 0
        have h8 : Real.sqrt y = 0 := by
          rw [Real.sqrt_eq_zero']
          nlinarith
        have h9 : Real.sqrt x ≤ Real.sqrt y := by
          rw [h5, h8]
          all_goals nlinarith
        exact h9
  exact h1