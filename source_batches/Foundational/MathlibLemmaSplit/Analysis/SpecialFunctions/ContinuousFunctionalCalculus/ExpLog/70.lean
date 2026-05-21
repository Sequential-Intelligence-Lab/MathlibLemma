import Mathlib

lemma CFC.real_exp_eq_normedSpace_exp'
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  cfc Real.exp a = exp ℝ a := by
  sorry
