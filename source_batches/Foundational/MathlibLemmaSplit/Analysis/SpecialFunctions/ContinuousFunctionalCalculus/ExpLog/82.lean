import Mathlib

lemma CFC.exp_isUnit_𝕜
  {A : Type*} [NormedRing A] [StarRing A] [GroupWithZero A]
  [RCLike 𝕜] [NormedAlgebra 𝕜 A]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  IsUnit (exp 𝕜 a) := by
  sorry
