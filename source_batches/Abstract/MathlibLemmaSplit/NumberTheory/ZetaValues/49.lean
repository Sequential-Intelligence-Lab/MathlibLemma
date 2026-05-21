import Mathlib

lemma bernoulliFun_dist_periodic (k : ℕ) :
    ∀ x : ℝ, bernoulliFun k (x + 1) - bernoulliFun k x = ite (k = 1) 1 0 := by
  sorry
