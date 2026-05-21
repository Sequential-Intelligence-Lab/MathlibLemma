import Mathlib

lemma eq_zero_of_norm_deriv_le_mul_norm_of_eq_zero_right'
    {f f' : ℝ → E} {K a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (ha : f a = 0)
    (bound : ∀ x ∈ Icc a b, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x ∈ Icc a b, f x = 0 := by
  sorry
