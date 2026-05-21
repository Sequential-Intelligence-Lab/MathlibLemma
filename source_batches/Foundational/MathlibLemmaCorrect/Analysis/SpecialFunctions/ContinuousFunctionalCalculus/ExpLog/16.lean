import Mathlib

lemma CFC.exp_zero_𝕜
  {A : Type*} [NormedRing A] [StarRing A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)] :
  exp 𝕜 (0 : A) = 1 := by
  sorry
