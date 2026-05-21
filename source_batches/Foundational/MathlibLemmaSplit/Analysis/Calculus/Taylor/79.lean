import Mathlib

theorem taylorWithinEval_eq_f_of_analytic
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (h : AnalyticOn ℝ f s) :
    ∀ᶠ x in 𝓝[s] x₀, ∀ n, taylorWithinEval f n s x₀ x → f x := by
  sorry
