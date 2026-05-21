import Mathlib

lemma CFC.exp_isUnit_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  IsUnit (exp ℝ a) := by
  sorry
