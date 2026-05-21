import Mathlib

lemma derivWithin_const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) :
    derivWithin (fun x => c • f x) s = fun x => c • derivWithin f s x := by
  sorry
