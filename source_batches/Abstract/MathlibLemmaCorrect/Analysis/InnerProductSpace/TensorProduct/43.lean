import Mathlib

lemma TensorProduct.adjoint_map_comp
    {𝕜 E F G H K L : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [FiniteDimensional 𝕜 H]
    (f₁ : E →ₗ[𝕜] F) (f₂ : F →ₗ[𝕜] G)
    (g₁ : H →ₗ[𝕜] K) (g₂ : K →ₗ[𝕜] L) :
    LinearMap.adjoint
      (TensorProduct.map (f₂.comp f₁) (g₂.comp g₁)) =
      TensorProduct.map (LinearMap.adjoint f₁ ∘ₗ LinearMap.adjoint f₂)
        (LinearMap.adjoint g₁ ∘ₗ LinearMap.adjoint g₂) := by
  sorry
