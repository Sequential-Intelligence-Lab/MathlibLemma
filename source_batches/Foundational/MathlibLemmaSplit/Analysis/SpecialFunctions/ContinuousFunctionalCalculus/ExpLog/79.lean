import Mathlib

lemma CFC.log_div_selfAdjoint_real
  {A : Type*} [NormedRing A] [StarRing A]
  [DivisionRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b)
  (hcomm : a * b = b * a)
  (hza : ∀ x ∈ spectrum ℝ a, x ≠ 0)
  (hzb : ∀ x ∈ spectrum ℝ b, x ≠ 0) :
  CFC.log (a / b) = CFC.log a - CFC.log b := by
  sorry
