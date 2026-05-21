import Mathlib

lemma HasDerivWithinAt.comp_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : 𝕜 → 𝕜} {x : 𝕜} {s : Set 𝕜} {f' g' : 𝕜}
    (hf : HasDerivWithinAt f f' (g ⁻¹' s) (g x))
    (hg : HasDerivWithinAt g g' s x) :
    HasDerivWithinAt (fun y => f (g y)) (g' * f') s x := by
  sorry
