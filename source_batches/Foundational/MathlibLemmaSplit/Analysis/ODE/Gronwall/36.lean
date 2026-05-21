import Mathlib

lemma eq_zero_of_abs_deriv_le_mul_abs_self_of_eq_zero_on_dense
    {f f' : ℝ → E} {K : ℝ}
    (hf : Continuous f)
    (hf' : ∀ x, HasDerivAt f (f' x) x)
    (hzero : ∀ x ∈ (Set.Icc (0 : ℝ) 1), f x = 0)
    (bound : ∀ x, ‖f' x‖ ≤ K * ‖f x‖) :
    ∀ x, f x = 0 := by
  sorry
