import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_add_sq (x y : ℝ) (hx : 0 ≤ x) :
    √(x + y ^ 2) ^ 2 = x + y ^ 2 := by
  -- We use the property that the square of the square root of a non-negative number equals the number itself.
  rw [sq_sqrt] <;> linarith [sq_nonneg y, hx]
  -- The `sq_sqrt` lemma states that for a non-negative number `a`, `(√a)^2 = a`.
  -- The `linarith` tactic is used to verify that the conditions for `sq_sqrt` are met, specifically that `x + y^2` is non-negative.
  -- `sq_nonneg y` ensures that `y^2` is non-negative, and `hx` ensures that `x` is non-negative.
  -- Together, these ensure that `x + y^2` is non-negative, satisfying the condition for `sq_sqrt`.
  <;> linarith [sq_nonneg y, hx]