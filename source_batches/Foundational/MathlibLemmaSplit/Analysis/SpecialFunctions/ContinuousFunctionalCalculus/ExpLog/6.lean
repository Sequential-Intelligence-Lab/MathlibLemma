import Mathlib

lemma CFC.log_pow_int
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) (ha : IsSelfAdjoint a)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0) :
  CFC.log (a ^ n) = (n : ℝ) • CFC.log a := by
  sorry
