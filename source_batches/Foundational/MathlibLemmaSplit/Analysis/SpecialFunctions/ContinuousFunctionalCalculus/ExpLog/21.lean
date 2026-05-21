import Mathlib

lemma CFC.exp_pos_of_isSelfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a) :
  0 < exp ℝ a := by
  sorry
