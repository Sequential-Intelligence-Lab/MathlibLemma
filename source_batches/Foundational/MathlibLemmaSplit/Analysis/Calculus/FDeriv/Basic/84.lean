import Mathlib

theorem DifferentiableAt.comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G} :
    DifferentiableAt 𝕜 f x →
    DifferentiableAt 𝕜 (fun y : G => (fun _ : F => c) (c)) x := by
  sorry
