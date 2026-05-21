import Mathlib

lemma deriv_exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) :
    deriv (fun x => Complex.exp (f x)) =
      fun x => Complex.exp (f x) * deriv f x := by
  sorry
