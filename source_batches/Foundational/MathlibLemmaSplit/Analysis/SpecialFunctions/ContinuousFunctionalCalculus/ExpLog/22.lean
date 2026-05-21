import Mathlib

lemma CFC.exp_le_exp_of_le_real
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (h : a ≤ b) :
  exp ℝ a ≤ exp ℝ b := by
  sorry
