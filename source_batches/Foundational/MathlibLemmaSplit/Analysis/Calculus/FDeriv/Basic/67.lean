import Mathlib

theorem DifferentiableAt.isBigO_sub_pow_two
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 f x) :
    (fun y => f y - f x - fderiv 𝕜 f x (y - x)) =O[𝓝 x] fun y => ‖y - x‖^2 := by
  sorry
