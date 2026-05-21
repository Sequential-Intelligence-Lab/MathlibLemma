import Mathlib

lemma deriv_const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) (f : 𝕜 → F) :
    deriv (fun x => c • f x) = fun x => c • deriv f x := by
  sorry
