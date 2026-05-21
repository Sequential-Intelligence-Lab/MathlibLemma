import Mathlib

lemma CFC.log_spectrum_subset_complex
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℂ A] [ContinuousFunctionalCalculus ℂ A (fun _ => True)]
  (a : A) :
  spectrum ℂ (CFC.log a) ⊆ Complex.log '' spectrum ℂ a := by
  sorry
