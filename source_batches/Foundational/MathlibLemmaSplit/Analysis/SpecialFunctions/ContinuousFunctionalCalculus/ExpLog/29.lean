import Mathlib

lemma CFC.log_map_algebraMap_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  CFC.log (algebraMap ℝ A r) = algebraMap ℝ A (Real.log r) := by
  sorry
