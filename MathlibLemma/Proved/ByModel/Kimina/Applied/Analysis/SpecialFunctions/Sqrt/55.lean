import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem sqrt_sq_le (x : ℝ) :
    (√(x ^ 2)) ≤ |x| := by
  have h1 : √(x^2) = |x| := by
    rw [Real.sqrt_sq_eq_abs]
  rw [h1]
  all_goals
    all_goals linarith