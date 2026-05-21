import Mathlib

theorem DifferentiableWithinAt.hasFDerivWithinAt_eq_of_eqOn
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x)
    (hfg : EqOn f g s) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 g s x := by
  sorry
