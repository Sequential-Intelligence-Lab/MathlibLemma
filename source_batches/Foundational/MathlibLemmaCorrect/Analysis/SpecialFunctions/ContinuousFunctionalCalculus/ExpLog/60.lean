import Mathlib

lemma CFC.exp_map_Cstar_subalgebra
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A]
  [CstarRing A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (S : CstarSubalgebra A) (a : S) :
  exp 𝕜 (a : A) ∈ S := by
  sorry
