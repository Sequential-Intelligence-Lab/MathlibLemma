import Mathlib

theorem fderiv_comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {c : F} {f : E → E} {x : E} :
    fderiv 𝕜 (fun y => (fun _ : F => c) (c)) x = 0 := by
  sorry
