import Mathlib

lemma CFC.log_exp_selfAdjoint_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsSelfAdjoint a) :
  CFC.log (exp ℝ a) = a := by
  sorry
