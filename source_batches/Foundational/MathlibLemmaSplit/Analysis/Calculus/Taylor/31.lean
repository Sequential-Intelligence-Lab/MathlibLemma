import Mathlib

theorem taylorWithinEval_hasDerivAt_center_succ
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} (n : ℕ) :
    HasDerivAt (taylorWithinEval f (n + 1) s x₀)
      (iteratedDerivWithin (n + 1) f s x₀) x₀ := by
  sorry
