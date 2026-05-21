import Mathlib

lemma derivWithin_mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin (fun y => f y * g y) s x =
      derivWithin f s x * g x + f x * derivWithin g s x := by
  sorry
