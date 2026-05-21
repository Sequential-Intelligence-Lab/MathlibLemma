import Mathlib

lemma CFC.log_mul_selfAdjoint_pow_nat
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (n : ℕ) (a : A) (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ (a ^ n), x ≠ 0) :
  CFC.log (a ^ n) = (n : ℝ) • CFC.log a := by
  sorry
