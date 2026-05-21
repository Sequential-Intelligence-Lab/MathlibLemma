import Mathlib

theorem taylorCoeffWithin_succ (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin f (n + 1) s x₀ =
      ((n + 1 : ℝ)⁻¹) • derivWithin (iteratedDerivWithin n f s) s x₀ := by
  sorry
