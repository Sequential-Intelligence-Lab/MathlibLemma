import Mathlib

lemma TensorProduct.inner_sum_tmul_right
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι : Type*} (s : Finset ι)
    (x : ι → E) (y : ι → F)
    (z : E ⊗[𝕜] F) :
    inner 𝕜 z (∑ i in s, x i ⊗ₜ[𝕜] y i) =
      ∑ i in s, inner 𝕜 z (x i ⊗ₜ[𝕜] y i) := by
  sorry
