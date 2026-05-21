import Mathlib

lemma derivWithin_pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) (s : Set 𝕜) :
    derivWithin (fun x => (f x)^n) s =
      fun x => n * (f x)^(n-1) * derivWithin f s x := by
  sorry
