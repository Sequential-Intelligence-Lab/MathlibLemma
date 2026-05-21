import Mathlib

lemma TensorProduct.inner_tmul_left_conjLinear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (y : F) :
    IsConjLinearMap 𝕜 (fun x : E => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry
