import Mathlib

lemma CFC.exp_nonneg_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [Algebra ℝ A] [PartialOrder A] [StarOrderedRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  0 ≤ exp ℝ a := by
  sorry
