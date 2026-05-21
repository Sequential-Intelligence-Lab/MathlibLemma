import Mathlib

theorem taylorWithinEval_flat_zero
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s)
    (hflat : ∀ n, iteratedDerivWithin n f s x₀ = 0) :
    ∀ n x, taylorWithinEval f n s x₀ x = 0 := by
  sorry
