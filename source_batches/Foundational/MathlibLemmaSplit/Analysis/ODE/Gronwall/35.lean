import Mathlib

lemma eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_left
    {f f' : ℝ → E} {K a b : ℝ}
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ x ∈ Ioc a b, HasDerivWithinAt f (f' x) (Iic x) x)
    (hb : f b = 0)
    (bound : ∀ x ∈ Ioc a b, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x ∈ Icc a b, f x = 0 := by
  sorry
