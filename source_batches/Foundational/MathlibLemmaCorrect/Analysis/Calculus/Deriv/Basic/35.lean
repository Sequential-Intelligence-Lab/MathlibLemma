import Mathlib

lemma HasDerivWithinAt.pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜} {n : ℕ}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => (f y)^n) (n * (f x)^(n-1) * f') s x := by
  sorry
