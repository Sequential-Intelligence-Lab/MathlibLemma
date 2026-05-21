import Mathlib

lemma TensorProduct.OrthonormalBasis.tensorProduct_coord_inner
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    {ι₁ ι₂ : Type*} [Fintype ι₁] [Fintype ι₂]
    (b₁ : OrthonormalBasis ι₁ 𝕜 E)
    (b₂ : OrthonormalBasis ι₂ 𝕜 F)
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 x y =
      ∑ ij, (b₁.tensorProduct b₂).repr x ij *
        conj ((b₁.tensorProduct b₂).repr y ij) := by
  sorry
