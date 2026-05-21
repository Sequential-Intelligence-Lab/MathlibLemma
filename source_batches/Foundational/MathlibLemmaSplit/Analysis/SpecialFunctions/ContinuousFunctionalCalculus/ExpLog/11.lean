import Mathlib

lemma CFC.log_isSelfAdjoint_of_isSelfAdjoint
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (CFC.log a) := by
  sorry
