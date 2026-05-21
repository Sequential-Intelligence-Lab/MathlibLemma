import Mathlib

lemma CFC.exp_series_eq_cfc_exp
  {𝕜 : Type*} [RCLike 𝕜]
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra 𝕜 A] [ContinuousFunctionalCalculus 𝕜 A (fun _ => True)]
  (a : A) :
  exp 𝕜 a = cfc (exp 𝕜) a := by
  sorry
