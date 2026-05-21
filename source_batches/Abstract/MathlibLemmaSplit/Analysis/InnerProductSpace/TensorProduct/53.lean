import Mathlib

lemma TensorProduct.inner_tmul_right_conjLinear
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) :
    IsConjLinearMap 𝕜 (fun y : F => inner 𝕜 (x ⊗ₜ[𝕜] y)) := by
  sorry
