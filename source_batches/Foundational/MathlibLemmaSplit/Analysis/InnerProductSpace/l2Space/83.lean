import Mathlib

theorem HilbertBasis.exists_orthonormal_family
    {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E] :
    ∃ (b : HilbertBasis κ 𝕜 E), True := by
  sorry
