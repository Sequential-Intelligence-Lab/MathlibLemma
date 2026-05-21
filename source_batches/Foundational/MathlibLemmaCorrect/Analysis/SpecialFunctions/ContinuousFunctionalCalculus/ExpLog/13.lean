import Mathlib

lemma CFC.exp_commute_of_commute
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [RCLike 𝕜] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : a * b = b * a) :
  exp 𝕜 a * exp 𝕜 b = exp 𝕜 b * exp 𝕜 a := by
  sorry
