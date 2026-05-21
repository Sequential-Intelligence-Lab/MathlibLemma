import Mathlib

lemma CFC.log_continuous_at
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [TopologicalSpace A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  ContinuousAt CFC.log a := by
  sorry
