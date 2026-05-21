import Mathlib

theorem taylorCoeffWithin_eq_iteratedDerivWithin (f : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    (k ! : ℝ) • taylorCoeffWithin f k s x₀ =
      iteratedDerivWithin k f s x₀ := by
  sorry
