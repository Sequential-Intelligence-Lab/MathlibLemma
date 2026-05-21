import Mathlib

lemma deriv_log'
    {𝕜 : Type*} [IsROrC 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => Complex.log (f y)) x =
      deriv f x / f x := by
  sorry
