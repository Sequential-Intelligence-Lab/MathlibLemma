import Mathlib

lemma sqrt_sq_eq_self_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    √(x ^ 2) = x := by
  simpa [Real.sqrt_sq, hx]
