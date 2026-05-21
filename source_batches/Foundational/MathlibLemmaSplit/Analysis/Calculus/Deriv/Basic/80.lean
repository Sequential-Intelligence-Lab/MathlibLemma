import Mathlib

lemma derivWithin_exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => Complex.exp (f x)) s =
      fun x => Complex.exp (f x) * derivWithin f s x := by
  sorry
