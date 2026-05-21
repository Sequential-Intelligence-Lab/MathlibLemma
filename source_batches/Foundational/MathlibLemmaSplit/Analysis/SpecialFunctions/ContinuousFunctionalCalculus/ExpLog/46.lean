import Mathlib

lemma CFC.exp_zsmul_real
  {A : Type*} [NormedRing A] [StarRing A]
  [GroupWithZero A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℤ) :
  exp ℝ (n • a) = (exp ℝ a) ^ n := by
  sorry
