import Mathlib

open scoped BigOperators

variable {E : Type _} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem taylorCoeffWithin_uniqueDiffOn
    (f : ℝ → E) (k : ℕ) {s : Set ℝ} {x₀ : ℝ}
    (hs : UniqueDiffOn ℝ s) (hx₀ : x₀ ∈ s) :
    taylorCoeffWithin f k s x₀ =
      ((Nat.factorial k : ℝ)⁻¹) • iteratedDerivWithin k f s x₀ := by
  sorry