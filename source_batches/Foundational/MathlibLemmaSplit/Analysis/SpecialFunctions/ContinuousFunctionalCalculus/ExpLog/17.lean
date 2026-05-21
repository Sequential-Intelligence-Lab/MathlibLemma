import Mathlib

lemma CFC.exp_neg
  {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  exp 𝕜 (-a) = (exp 𝕜 a)⁻¹ := by
  sorry
