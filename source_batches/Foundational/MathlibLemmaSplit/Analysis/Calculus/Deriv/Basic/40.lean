import Mathlib

lemma deriv_neg'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) :
    deriv (fun x => - f x) = fun x => - deriv f x := by
  sorry
