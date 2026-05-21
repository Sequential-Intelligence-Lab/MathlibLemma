import Mathlib

lemma CFC.exp_add_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a b : A) (hcomm : a * b = b * a) :
  exp ℝ (a + b) = exp ℝ a * exp ℝ b := by
  sorry
