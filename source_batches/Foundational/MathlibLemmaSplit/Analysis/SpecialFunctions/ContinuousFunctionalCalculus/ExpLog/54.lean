import Mathlib

lemma CFC.exp_norm_bound
  {A : Type*} [NormedRing A] [StarRing A] [NormedAlgebra 𝕜 A] [RCLike 𝕜]
  [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  ‖exp 𝕜 a‖ ≤ Real.exp ‖a‖ := by
  sorry
