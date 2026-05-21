import Mathlib

lemma CFC.log_pow_two_eq_two_smul_log
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (hz : ∀ x ∈ spectrum ℝ (a ^ 2), x ≠ 0) :
  CFC.log (a ^ 2) = (2 : ℝ) • CFC.log a := by
  sorry
