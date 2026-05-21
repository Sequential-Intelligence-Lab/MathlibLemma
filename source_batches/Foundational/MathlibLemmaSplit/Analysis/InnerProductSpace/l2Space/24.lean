import Mathlib

theorem IsHilbertSum.eq_iff_inner_eq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : IsHilbertSum 𝕜 G V)
    (x y : E) :
    (x = y) ↔ (∀ f : lp G 2, ⟪hV.linearIsometryEquiv x, f⟫ = ⟪hV.linearIsometryEquiv y, f⟫) := by
  sorry
