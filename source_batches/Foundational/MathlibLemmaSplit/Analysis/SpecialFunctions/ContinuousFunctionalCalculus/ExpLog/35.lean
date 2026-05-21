import Mathlib

lemma CFC.log_pow_nat_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℕ) (hz : ∀ x ∈ spectrum ℝ (a ^ n), x ≠ 0) :
  CFC.log (a ^ n) = n • CFC.log a := by
  sorry
