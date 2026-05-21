import Mathlib

theorem taylorWithinEval_hasDerivAt_center
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} (n : ℕ) :
    HasDerivAt (fun x => taylorWithinEval f n s x x)
      (iteratedDerivWithin (n + 1) f s x₀) x₀ := by
  sorry
