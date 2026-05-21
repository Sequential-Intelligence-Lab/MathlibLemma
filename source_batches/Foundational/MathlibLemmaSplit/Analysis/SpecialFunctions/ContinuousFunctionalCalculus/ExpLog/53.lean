import Mathlib

lemma CFC.log_norm_bound
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  ‖CFC.log a‖ ≤ Real.log (1 + ‖a‖) := by
  sorry
