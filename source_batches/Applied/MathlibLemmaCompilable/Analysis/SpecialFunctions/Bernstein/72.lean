import Mathlib

-- 73. A lemma about approximation of piecewise linear functions by Bernstein polynomials
lemma bernsteinApproximation_piecewise_linear
    (f : ContinuousMap ℝ ℝ)
    (hpl :
      ∀ x y : ℝ, x ≠ y →
        ∃ a b : ℝ,
          f = a • (ContinuousMap.id ℝ) + ContinuousMap.const ℝ b) :
    ∀ᶠ n : ℕ in Filter.atTop, True := by
  sorry