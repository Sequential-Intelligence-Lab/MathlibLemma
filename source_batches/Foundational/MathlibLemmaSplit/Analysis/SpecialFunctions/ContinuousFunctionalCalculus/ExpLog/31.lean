import Mathlib

lemma CFC.log_mul_selfAdjoint_pow_two
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ (a ^ 2), x ≠ 0) :
  CFC.log (a ^ 2) = 2 • CFC.log a := by
  sorry
