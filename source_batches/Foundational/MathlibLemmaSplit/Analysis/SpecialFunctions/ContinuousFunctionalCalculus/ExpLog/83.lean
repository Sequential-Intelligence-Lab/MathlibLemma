import Mathlib

lemma CFC.log_isSelfAdjoint_hMul
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : Commute a b)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry
