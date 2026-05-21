import Mathlib

-- 73. A lemma about approximation of piecewise linear functions by Bernstein polynomials
lemma bernsteinApproximation_piecewise_linear
    (f : C(I, ℝ))
    (hpl : ∀ x y, x ≠ y → ∃ a b, f = a • (ContinuousMap.id _ ) + ContinuousMap.const _ b) :
    ∀ᶠ n in Filter.atTop, True := by
  sorry
