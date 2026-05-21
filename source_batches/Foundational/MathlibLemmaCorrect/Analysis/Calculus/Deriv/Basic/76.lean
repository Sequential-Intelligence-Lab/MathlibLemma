import Mathlib

lemma HasDerivAt.log'
    {𝕜 : Type*} [IsROrC 𝕜]
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasDerivAt f f' x)
    (hx : f x ≠ 0) :
    HasDerivAt (fun y => Complex.log (f y)) (f' / f x) x := by
  sorry
