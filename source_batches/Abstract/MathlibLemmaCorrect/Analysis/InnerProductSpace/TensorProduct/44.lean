import Mathlib

lemma TensorProduct.adjoint_map_isometry_self
    {𝕜 E F G H : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [FiniteDimensional 𝕜 H]
    (f : E →ₗ[𝕜] F) (g : G →ₗ[𝕜] H)
    (hf : f.adjoint.comp f = 1) (hg : g.adjoint.comp g = 1) :
    (TensorProduct.map f g).adjoint.comp (TensorProduct.map f g) = 1 := by
  sorry
