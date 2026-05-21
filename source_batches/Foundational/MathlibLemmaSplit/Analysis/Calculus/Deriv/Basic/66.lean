import Mathlib

lemma deriv_comp_mul_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (a : 𝕜) (f : 𝕜 → 𝕜) :
    deriv (fun x => f (a * x)) =
      fun x => a * deriv f (a * x) := by
  sorry
