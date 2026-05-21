import Mathlib

lemma CFC.log_mul_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (h : a * b = b * a)
  (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (ha_spec : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hb_spec : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a * b) = CFC.log a + CFC.log b := by
  sorry
