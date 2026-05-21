import Mathlib

theorem HilbertBasis.map_linearIsometryEquiv_apply
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (e : E ≃ₗᵢ[𝕜] F) (i : ι) :
    (HilbertBasis.map_linearIsometryEquiv b e : HilbertBasis ι 𝕜 F) i = e (b i) := by
  sorry
