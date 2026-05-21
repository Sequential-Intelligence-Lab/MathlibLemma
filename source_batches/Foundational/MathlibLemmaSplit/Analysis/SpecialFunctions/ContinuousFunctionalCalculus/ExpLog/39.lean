import Mathlib

lemma CFC.log_zero_real'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] :
  CFC.log (0 : A) = 0 := by
  sorry
