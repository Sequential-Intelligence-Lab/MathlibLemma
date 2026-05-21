import Mathlib

lemma CFC.log_mul_selfAdjoint_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : a * b = b * a)
  (hz : ∀ x ∈ spectrum ℝ (a * b), x ≠ 0) :
  CFC.log (a * b) = CFC.log (b * a) := by
  sorry
