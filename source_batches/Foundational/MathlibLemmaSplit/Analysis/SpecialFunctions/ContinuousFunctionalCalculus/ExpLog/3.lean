import Mathlib

lemma CFC.log_star
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  CFC.log (star a) = star (CFC.log a) := by
  sorry
