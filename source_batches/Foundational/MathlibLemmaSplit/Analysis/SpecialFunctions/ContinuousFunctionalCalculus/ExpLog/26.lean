import Mathlib

lemma CFC.exp_log_exp_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsStrictlyPositive (exp ℝ a)) :
  exp ℝ (CFC.log (exp ℝ a)) = exp ℝ a := by
  sorry
