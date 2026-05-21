import Mathlib

lemma deriv_const_add'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : F) (f : 𝕜 → F) :
    deriv (fun x => c + f x) = fun x => deriv f x := by
  sorry
