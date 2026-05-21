import Mathlib

lemma CFC.exp_injective_real
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {a b : A} :
  exp ℝ a = exp ℝ b → a = b := by
  sorry
