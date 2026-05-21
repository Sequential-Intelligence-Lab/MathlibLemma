import Mathlib

lemma CFC.exp_spectrum_subset_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  spectrum ℝ (exp ℝ a) ⊆ Real.exp '' spectrum ℝ a := by
  sorry
