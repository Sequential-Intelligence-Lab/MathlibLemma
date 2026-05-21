import Mathlib

theorem taylorWithinEval_mono_set
    (f : ℝ → E) (n : ℕ) {s t : Set ℝ} (hst : s ⊆ t) (x₀ x : ℝ)
    (hUnique : UniqueDiffOn ℝ t)
    (hf : ContDiffOn ℝ n f t)
    (hx₀ : x₀ ∈ s) :
    taylorWithinEval f n s x₀ x = taylorWithinEval f n t x₀ x := by
  sorry
