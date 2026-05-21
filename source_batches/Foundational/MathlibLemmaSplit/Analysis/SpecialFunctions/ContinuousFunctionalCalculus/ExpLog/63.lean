import Mathlib

lemma CFC.log_mul_selfAdjoint_of_commute'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : Commute a b)
  (hz : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hz' : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry
