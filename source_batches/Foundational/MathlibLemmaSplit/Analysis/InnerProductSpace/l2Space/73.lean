import Mathlib

theorem HilbertBasis.repr_comp_isometry
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis ι 𝕜 F)
    (e : E ≃ₗᵢ[𝕜] F) :
    True := by
  sorry
