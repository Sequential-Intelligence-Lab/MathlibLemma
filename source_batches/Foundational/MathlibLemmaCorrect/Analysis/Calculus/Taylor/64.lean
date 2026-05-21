import Mathlib

theorem taylorCoeffWithin_zero_iff_flat
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ}
    (hf : ContDiffOn ℝ ∞ f s) :
    (∀ k : ℕ, taylorCoeffWithin f k s x₀ = 0) ↔
      ∀ n, iteratedDerivWithin n f s x₀ = 0 := by
  sorry
