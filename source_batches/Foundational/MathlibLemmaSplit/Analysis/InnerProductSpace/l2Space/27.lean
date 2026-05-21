import Mathlib

theorem IsHilbertSum.orthogonalFamily_orthonormal
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : IsHilbertSum 𝕜 G V)
    (i : ι) :
    Orthonormal 𝕜 fun x : G i => V i x := by
  sorry
