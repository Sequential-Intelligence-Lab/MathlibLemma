import Mathlib

lemma CFC.exp_isSelfAdjoint_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (exp ℝ a) := by
  sorry
