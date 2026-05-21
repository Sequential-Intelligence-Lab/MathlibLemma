import Mathlib

lemma integral_inv_one_add_sq_mul (a b c : ℝ) :
    ∫ x in a..b, 1 / (1 + (c * x)^2) =
      (Real.arctan (c * b) - Real.arctan (c * a)) / c := by
  sorry
