import Mathlib

theorem taylorCoeffWithin_uniqueDiffOn
    (f : ℝ → E) (k : ℕ) {s : Set ℝ} {x₀ : ℝ}
    (hs : UniqueDiffOn ℝ s) (hx₀ : x₀ ∈ s) :
    taylorCoeffWithin f k s x₀ =
      (k ! : ℝ)⁻¹ • iteratedDerivWithin k f s x₀ := by
  sorry
