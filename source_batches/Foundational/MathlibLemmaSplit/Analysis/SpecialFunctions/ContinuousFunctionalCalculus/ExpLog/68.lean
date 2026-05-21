import Mathlib

lemma CFC.exp_spectrum_subset_complex
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℂ A] [ContinuousFunctionalCalculus ℂ A (fun _ => True)]
  (a : A) :
  spectrum ℂ (exp ℂ a) ⊆ Complex.exp '' spectrum ℂ a := by
  sorry
