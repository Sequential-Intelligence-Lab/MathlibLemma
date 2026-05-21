import Mathlib

theorem lp.inner_map_isometry {ι 𝕜 : Type*} [RCLike 𝕜]
    {G G' : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [∀ i, NormedAddCommGroup (G' i)] [∀ i, InnerProductSpace 𝕜 (G' i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] G' i) (f g : lp G 2) :
    ⟪fun i => V i (f i), fun i => V i (g i)⟫ = ⟪f, g⟫ := by
  sorry
