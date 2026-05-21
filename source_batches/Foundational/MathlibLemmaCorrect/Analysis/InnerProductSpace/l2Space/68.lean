import Mathlib

theorem HilbertBasis.orthogonalProjection_eq_tsum
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {U : Submodule 𝕜 E} [CompleteSpace U]
    (b : HilbertBasis ι 𝕜 U) (x : E) :
    U.orthogonalProjection x = ∑' i, ⟪(b i : E), x⟫ • (b i : E) := by
  sorry
