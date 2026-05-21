import Mathlib

lemma CFC.log_isSelfAdjoint'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  IsSelfAdjoint (CFC.log a) := by
  sorry
