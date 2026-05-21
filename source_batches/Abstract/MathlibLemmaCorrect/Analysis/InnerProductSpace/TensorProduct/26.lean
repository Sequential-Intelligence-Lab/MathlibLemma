import Mathlib

lemma TensorProduct.inner_tmul_orthonormal_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (v : ι → E) (hv : Orthonormal 𝕜 v)
    (i j : ι) (y y' : F) :
    inner 𝕜 (v i ⊗ₜ[𝕜] y) (v j ⊗ₜ[𝕜] y') =
      (if i = j then 1 else 0) * inner 𝕜 y y' := by
  sorry
