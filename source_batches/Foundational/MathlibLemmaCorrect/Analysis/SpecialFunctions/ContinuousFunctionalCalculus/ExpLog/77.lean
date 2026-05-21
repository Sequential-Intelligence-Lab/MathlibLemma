import Mathlib

lemma CFC.log_strictlyPositive_real
  {A : Type*} [NormedRing A] [StarRing A]
  [PartialOrder A] [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsStrictlyPositive a) :
  IsSelfAdjoint (CFC.log a) := by
  sorry
