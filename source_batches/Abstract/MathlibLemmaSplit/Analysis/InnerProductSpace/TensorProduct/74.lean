import Mathlib

lemma TensorProduct.inner_eq_zero_iff_orthogonal_all_tmul_left
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (x : E ⊗[𝕜] F) :
    x = 0 ↔ ∀ a b, inner 𝕜 (a ⊗ₜ[𝕜] b) x = 0 := by
  sorry
