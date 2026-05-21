import Mathlib

lemma bernoulliFun_reflection (k : ℕ) (x : ℝ) :
    bernoulliFun k (1 - x) =
      ((-1 : ℝ)^k * bernoulliFun k x + ite (k = 1) 1 0) := by
  sorry
