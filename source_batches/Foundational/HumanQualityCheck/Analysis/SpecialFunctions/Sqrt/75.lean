import Mathlib

-- Requires `0 ≤ y`. If `y < 0`, then `x + y < x`, making `√(x + y) < √x`.
-- Since `√y` defaults to `0` for negative inputs, the RHS becomes strictly smaller than the LHS.
lemma sqrt_le_add (x y : ℝ) :
    √x ≤ √(x + y) + √y := by
  sorry
