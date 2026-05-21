import Mathlib

lemma bernoulliFun_integral_mul_exp (k : ℕ) (t : ℝ) :
    ∫ x in 0..1, bernoulliFun k x * Real.exp (t * x) =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).evalDeriv (Real.exp t) := by
  sorry
