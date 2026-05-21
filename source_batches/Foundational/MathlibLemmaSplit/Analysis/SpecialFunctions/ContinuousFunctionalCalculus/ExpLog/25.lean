import Mathlib

lemma CFC.log_involutive_on_positive
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) :
  CFC.log (exp ℝ (CFC.log a)) = CFC.log a := by
  sorry
