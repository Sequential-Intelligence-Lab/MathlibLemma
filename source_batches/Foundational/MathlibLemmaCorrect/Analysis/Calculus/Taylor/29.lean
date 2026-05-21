import Mathlib

theorem taylorWithinEval_differentiableAt_succ
    {f : ℝ → E} {s : Set ℝ} {x₀ x : ℝ} (n : ℕ) :
    DifferentiableAt ℝ (taylorWithinEval f (n + 1) s x₀) x := by
  sorry
