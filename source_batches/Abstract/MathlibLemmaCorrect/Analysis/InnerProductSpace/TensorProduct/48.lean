import Mathlib

lemma TensorProduct.inner_isClosed
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F] :
    IsClosed (Set.range fun p : (E ⊗[𝕜] F) × (E ⊗[𝕜] F) =>
      inner 𝕜 p.1 p.2) := by
  sorry
