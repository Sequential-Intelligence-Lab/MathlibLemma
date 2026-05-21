import Mathlib

lemma CFC.log_isSelfAdjoint_smul
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {r : ℝ} {a : A} (ha : IsSelfAdjoint a) :
  IsSelfAdjoint (CFC.log (r • a)) := by
  sorry
