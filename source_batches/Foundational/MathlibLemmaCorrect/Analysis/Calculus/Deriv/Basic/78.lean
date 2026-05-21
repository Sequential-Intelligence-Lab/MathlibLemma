import Mathlib

lemma HasDerivAt.exp'
    {𝕜 : Type*} [IsROrC 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun y => Complex.exp (f y)) (Complex.exp (f x) * f') x := by
  sorry
