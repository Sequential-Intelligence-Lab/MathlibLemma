import Mathlib

lemma CFC.exp_real_algebraMap_subsingleton
  {A : Type*} [NormedRing A] [Subsingleton A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  exp ℝ (algebraMap ℝ A r) = 0 := by
  sorry
