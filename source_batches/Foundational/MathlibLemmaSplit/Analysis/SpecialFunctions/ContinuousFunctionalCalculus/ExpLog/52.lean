import Mathlib

lemma CFC.exp_comp_hom_spectrum
  {A B : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [NormedRing B] [StarRing B] [NormedAlgebra 𝕜 B] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  [ContinuousFunctionalCalculus 𝕜 B (fun _ => True)]
  (φ : A →⋆ₐ[𝕜] B) (a : A) :
  φ (exp 𝕜 a) = exp 𝕜 (φ a) := by
  sorry
