import Mathlib

theorem taylorWithinEval_eq_f_of_all_deriv_zero
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s)
    (hflat : ∀ n, iteratedDerivWithin n f s x₀ = 0) :
    ∀ x ∈ s, f x = f x₀ := by
  sorry
