import Mathlib

theorem DifferentiableWithinAt.comp_of_mem_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    {s : Set E} {x : E}
    (hg : DifferentiableAt 𝕜 g (f x))
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hx : x ∈ closure s) :
    DifferentiableWithinAt 𝕜 (fun y => g (f y)) s x := by
  sorry
