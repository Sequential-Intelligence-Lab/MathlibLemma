import Mathlib

theorem OrthogonalFamily.linearIsometry_isometry_on_finite_support
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [DecidableEq ι]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : OrthogonalFamily 𝕜 G V)
    (f : ∀ᶠ i in (Filter.cofinite : Filter ι), True) :
    True := by
  sorry