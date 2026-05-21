import Mathlib

theorem HilbertBasis.finite_spans_dense'
    {ι 𝕜 : Type*} [DecidableEq E] [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    Dense (⋃ (J : Finset ι), span 𝕜 (J.image (b : ι → E))) := by
  sorry
