import Mathlib

lemma bernoulliFun_integral_pow (k : ℕ) (m : ℕ) :
    ∫ x in 0..1, bernoulliFun k x * x^m =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).evalDeriv
        (1 / (m+1 : ℝ)) := by
  sorry
