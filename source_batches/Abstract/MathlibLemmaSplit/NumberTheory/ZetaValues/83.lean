import Mathlib

lemma bernoulliFun_sum_periodic (k : ℕ) (N : ℕ) :
    (∑ n in Finset.range N, bernoulliFun k (x + n)) =
      N * bernoulliFun k x + (ite (k = 1) (N*(N-1)/2 : ℝ) 0) := by
  sorry
