import Mathlib

theorem HasFDerivAt.subsingleton_preimage_of_subsingleton_kernel
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasFDerivAt f f' x)
    (hker : (ker f').Subsingleton) :
    ∀ᶠ y in 𝓝 x, {z | f z = f y} ⊆ {x} := by
  sorry
