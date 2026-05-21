import Mathlib

lemma derivWithin_sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => f x - g x) s = fun x => derivWithin f s x - derivWithin g s x := by
  sorry
