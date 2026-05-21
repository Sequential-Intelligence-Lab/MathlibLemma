import Mathlib

lemma bernoulli_polynomial_roots_bound (k : ℕ) :
    ∀ z : ℂ, z ∈ (Polynomial.map (algebraMap ℚ ℂ) (Polynomial.bernoulli k)).roots →
      ‖z‖ ≤ (k+1) := by
  sorry
