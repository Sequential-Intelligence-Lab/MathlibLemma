import Mathlib

theorem taylorCoeffWithin_mono_set
    (f : ℝ → E) (k : ℕ) {s t : Set ℝ} (hst : s ⊆ t) (x₀ : ℝ)
    (hUnique : UniqueDiffOn ℝ t)
    (hf : ContDiffOn ℝ k f t)
    (hx₀ : x₀ ∈ s) :
    taylorCoeffWithin f k s x₀ = taylorCoeffWithin f k t x₀ := by
  sorry
