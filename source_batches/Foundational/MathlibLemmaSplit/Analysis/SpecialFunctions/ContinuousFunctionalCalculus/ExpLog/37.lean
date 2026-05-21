import Mathlib

lemma CFC.log_eq_zero_iff_eq_one_real
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a : A} (ha : IsSelfAdjoint a)
  (hz : ∀ x ∈ spectrum ℝ a, 0 < x) :
  CFC.log a = 0 ↔ a = 1 := by
  sorry
