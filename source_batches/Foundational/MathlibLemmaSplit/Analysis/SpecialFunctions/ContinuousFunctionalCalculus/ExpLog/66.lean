import Mathlib

lemma CFC.log_spectrum_subset_real
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) :
  spectrum ℝ (CFC.log a) ⊆ Real.log '' spectrum ℝ a := by
  sorry
