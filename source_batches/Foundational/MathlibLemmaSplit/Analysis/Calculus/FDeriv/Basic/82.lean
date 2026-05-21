import Mathlib

theorem fderivWithin_comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {c : F} {f : E → E}
    {s : Set E} {x : E} :
    fderivWithin 𝕜 (fun y => (fun _ : F => c) (c)) s x = 0 := by
  sorry
