import Mathlib

lemma TensorProduct.inner_tmul_orthonormal_right
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (v : ι → F) (hv : Orthonormal 𝕜 v)
    (i j : ι) (x x' : E) :
    inner 𝕜 (x ⊗ₜ[𝕜] v i) (x' ⊗ₜ[𝕜] v j) =
      inner 𝕜 x x' * (if i = j then 1 else 0) := by
  sorry
