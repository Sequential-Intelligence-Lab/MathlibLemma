import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma sqrt_sq_ge (x : ℝ) :
    |x| ≤ √(x ^ 2) := by
  have h1 : √(x ^ 2) = |x| := by
    rw [Real.sqrt_sq_eq_abs]
  rw [h1]
  all_goals
    try simp