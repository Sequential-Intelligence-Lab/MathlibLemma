import Mathlib

lemma bernoulliFun_sum_shift (k : ℕ) (N : ℕ) :
    (∑ n in Finset.range N, bernoulliFun k ((n : ℝ)/N)) =
      (N^(1-k) * (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli k)).eval 1) := by
  sorry
