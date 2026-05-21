import Mathlib

lemma deriv_sub'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f g : 𝕜 → 𝕜) :
    deriv (fun x => f x - g x) = fun x => deriv f x - deriv g x := by
  sorry
