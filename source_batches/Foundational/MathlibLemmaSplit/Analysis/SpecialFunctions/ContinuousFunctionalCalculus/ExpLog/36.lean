import Mathlib

lemma CFC.log_mul_comm_selfAdjoint
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a b : A) (hcomm : a * b = b * a)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0)
  (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry
