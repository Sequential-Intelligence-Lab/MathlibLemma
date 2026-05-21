import Mathlib

lemma CFC.exp_nsmul_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (n : ℕ) :
  exp ℝ (n • a) = (exp ℝ a) ^ n := by
  sorry
