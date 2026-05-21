import Mathlib

theorem OrthogonalFamily.linearIsometry_inner_eq_tsum {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : OrthogonalFamily 𝕜 G V)
    (f g : lp G 2) :
    ⟪hV.linearIsometry f, hV.linearIsometry g⟫
      = ∑' i, ⟪V i (f i), V i (g i)⟫ := by
  sorry
