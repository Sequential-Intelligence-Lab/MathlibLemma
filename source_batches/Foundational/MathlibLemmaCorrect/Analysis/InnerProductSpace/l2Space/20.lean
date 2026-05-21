import Mathlib

theorem IsHilbertSum.linearIsometryEquiv_symm_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) (f g : lp G 2) :
    ⟪hV.linearIsometryEquiv.symm f, hV.linearIsometryEquiv.symm g⟫
      = ⟪f, g⟫ := by
  sorry
