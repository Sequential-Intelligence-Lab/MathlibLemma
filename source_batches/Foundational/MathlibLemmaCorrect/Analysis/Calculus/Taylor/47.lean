import Mathlib

theorem taylorCoeffWithin_iteratedDeriv_succ
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    (n.succ ! : ℝ) • taylorCoeffWithin f (n + 1) s x₀ =
      iteratedDerivWithin (n + 1) f s x₀ := by
  sorry
