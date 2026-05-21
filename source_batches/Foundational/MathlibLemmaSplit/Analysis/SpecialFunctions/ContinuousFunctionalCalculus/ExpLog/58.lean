import Mathlib

lemma CFC.exp_uniformContinuous_on
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [TopologicalSpace A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  {s : Set A} :
  UniformContinuousOn (fun x : A => exp 𝕜 x) s := by
  sorry
