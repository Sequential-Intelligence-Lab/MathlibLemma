import Mathlib

lemma CFC.exp_add_of_commute' {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : a * b = b * a) :
  exp 𝕜 (a + b) = exp 𝕜 b * exp 𝕜 a := by
  sorry
