import Mathlib

lemma CFC.exp_real_commute_algebraMap
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (r : ℝ) :
  exp ℝ (a + algebraMap ℝ A r) = exp ℝ a * algebraMap ℝ A (Real.exp r) := by
  sorry
