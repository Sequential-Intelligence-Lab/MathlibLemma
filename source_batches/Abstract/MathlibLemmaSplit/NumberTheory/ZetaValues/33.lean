import Mathlib

lemma bernoulliFun_rat (k : ℕ) (q : ℚ) :
    bernoulliFun k q =
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval q := by
  sorry
