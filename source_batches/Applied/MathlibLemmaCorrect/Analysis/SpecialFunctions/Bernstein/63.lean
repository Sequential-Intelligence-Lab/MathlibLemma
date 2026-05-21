import Mathlib

-- 64. A lemma about approximation of derivatives by Bernstein polynomials for smooth `f`
lemma bernsteinApproximation_derivative
    (f : ℝ → ℝ) (hf : ContDiff ℝ 2 f) :
    ∀ x ∈ Set.Icc (0 : ℝ) 1,
    Tendsto (fun n => (Polynomial.derivative (bernsteinPolynomial ℝ n 1)).eval x)
      atTop
      (𝓝 (deriv f x)) := by
  sorry
