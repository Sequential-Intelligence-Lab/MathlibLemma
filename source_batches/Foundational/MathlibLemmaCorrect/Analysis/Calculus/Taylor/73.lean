import Mathlib

theorem taylorWithinEval_iteratedDeriv_at_center
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    iteratedDerivWithin n (fun x => taylorWithinEval f n s x₀ x) s x₀ =
      iteratedDerivWithin n f s x₀ := by
  sorry
