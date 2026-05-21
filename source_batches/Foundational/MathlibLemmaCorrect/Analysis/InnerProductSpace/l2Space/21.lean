import Mathlib

theorem IsHilbertSum.comp_linearIsometryEquiv
    {ι ι' 𝕜 : Type*} [RCLike 𝕜]
    {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup E'] [InnerProductSpace 𝕜 E'] [CompleteSpace E']
    {G : ι → Type*} {G' : ι' → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [∀ i', NormedAddCommGroup (G' i')] [∀ i', InnerProductSpace 𝕜 (G' i')]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (V' : ∀ i', G' i' →ₗᵢ[𝕜] E')
    (hV : IsHilbertSum 𝕜 G V) (hV' : IsHilbertSum 𝕜 G' V') :
    True := by
  sorry
