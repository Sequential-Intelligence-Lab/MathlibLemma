import Mathlib

lemma Real.rpow_abs_self {x y : ℝ} (hx : 0 ≤ x) :
    |x| ^ y = x ^ y := by
  have h : |x| = x := abs_of_nonneg hx
  simpa [h]
