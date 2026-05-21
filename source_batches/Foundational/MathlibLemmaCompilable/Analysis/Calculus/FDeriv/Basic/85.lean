import Mathlib

theorem DifferentiableAt.comp_const_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G} :
    DifferentiableAt 𝕜 f x →
    DifferentiableAt 𝕜 (fun y : G => (fun _ : E => c) (c)) x := by
  sorry
