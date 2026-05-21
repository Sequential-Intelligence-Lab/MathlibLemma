import Mathlib

lemma derivWithin_comp_affine'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a b : 𝕜) (f : 𝕜 → 𝕜) (s : Set 𝕜) :
    derivWithin (fun x => f (a * x + b)) s =
      fun x => a * derivWithin f ((fun y => a * y + b) '' s) (a * x + b) := by
  sorry
