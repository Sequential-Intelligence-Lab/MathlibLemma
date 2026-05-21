import Mathlib

lemma derivWithin_abs'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    derivWithin (fun y => ‖f y‖) s x =
      Real.sign (f x) * derivWithin f s x := by
  sorry
