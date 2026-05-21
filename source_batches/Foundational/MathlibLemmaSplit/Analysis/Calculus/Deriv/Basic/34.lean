import Mathlib

lemma HasDerivAt.pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜} {n : ℕ}
    {f : 𝕜 → 𝕜} {f' : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => (f y)^n) (n * (f x)^(n-1) * f') x := by
  sorry
