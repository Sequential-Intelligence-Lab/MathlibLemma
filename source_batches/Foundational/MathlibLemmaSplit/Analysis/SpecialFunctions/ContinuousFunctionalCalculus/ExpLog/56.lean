import Mathlib

lemma CFC.exp_continuous_at
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [TopologicalSpace A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  ContinuousAt (fun x : A => exp 𝕜 x) a := by
  sorry
