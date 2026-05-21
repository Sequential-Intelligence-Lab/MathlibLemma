import Mathlib

lemma TensorProduct.inner_ext_iff_basis_tmul_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    (e : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 E)) 𝕜 E)
    (f : OrthonormalBasis (Fin (FiniteDimensional.finrank 𝕜 F)) 𝕜 F)
    (x y : E ⊗[𝕜] F) :
    x = y ↔
      ∀ i j, inner 𝕜 (e i ⊗ₜ[𝕜] f j) x = inner 𝕜 (e i ⊗ₜ[𝕜] f j) y := by
  sorry
