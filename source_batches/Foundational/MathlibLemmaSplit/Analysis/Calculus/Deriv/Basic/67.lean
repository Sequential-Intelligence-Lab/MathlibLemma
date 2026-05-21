import Mathlib

lemma deriv_comp_mul_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun x => f (x * a)) =
      fun x => deriv f (x * a) * a := by
  sorry
