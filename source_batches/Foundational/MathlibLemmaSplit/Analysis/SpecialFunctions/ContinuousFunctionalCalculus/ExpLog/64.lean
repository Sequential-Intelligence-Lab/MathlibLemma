import Mathlib

lemma CFC.exp_add_commute'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {a b : A} (h : Commute a b) :
  exp 𝕜 (a + b) = exp 𝕜 a * exp 𝕜 b := by
  sorry
