import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.rpow_half (x : ℝ) (hx : 0 ≤ x) : x ^ (1 / 2 : ℝ) = √x := by
  have h1 : x ^ (1 / 2 : ℝ) = Real.sqrt x := by
    have h2 : Real.sqrt x = x ^ (1 / 2 : ℝ) := by
      rw [Real.sqrt_eq_rpow]
      all_goals
        try linarith
    linarith
  have h3 : Real.sqrt x = √x := by
    rfl
  rw [h1]
  all_goals
    try simp [h3]