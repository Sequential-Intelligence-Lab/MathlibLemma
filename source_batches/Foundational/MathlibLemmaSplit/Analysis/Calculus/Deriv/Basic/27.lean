import Mathlib

lemma derivWithin_inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    derivWithin (fun y => (f y)⁻¹) s x =
      - derivWithin f s x / (f x)^2 := by
  sorry
