import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sub_sq (x y : ℝ) (hxy : y ≤ x) :
    √(x - y) ^ 2 = x - y := by
  -- Use the property that √(a^2) = |a| and simplify using the fact that x - y ≥ 0
  rw [sq_sqrt] <;> linarith
  -- The `linarith` tactic confirms that x - y ≥ 0, ensuring the simplification is valid
  <;> linarith
  <;> linarith
  <;> linarith