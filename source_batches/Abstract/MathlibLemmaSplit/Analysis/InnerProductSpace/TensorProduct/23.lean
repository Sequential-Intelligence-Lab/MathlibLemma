import Mathlib

lemma TensorProduct.one_dimensional_inner_equiv
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    (hE : FiniteDimensional.finrank 𝕜 E = 1)
    (hF : FiniteDimensional.finrank 𝕜 F = 1) :
    ∃ (i : E ⊗[𝕜] F ≃ₗᵢ[𝕜] 𝕜),
      ∀ x, ‖x‖ = ‖i x‖ := by
  sorry
