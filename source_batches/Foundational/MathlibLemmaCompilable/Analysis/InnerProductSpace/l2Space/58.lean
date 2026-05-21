import Mathlib

theorem HilbertBasis.restrict_scalars
    {ι 𝕜 𝕜' : Type*}
    [RCLike 𝕜]
    [NormedField 𝕜']
    [SMul 𝕜' 𝕜]
    {E : Type*}
    [NormedAddCommGroup E]
    [InnerProductSpace 𝕜 E]
    [NormedSpace 𝕜' E]
    [IsScalarTower 𝕜' 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    True := by
  sorry