import Mathlib

lemma TensorProduct.inner_tmul_tmul_orthonormal_both
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {ι₁ ι₂ : Type*}
    (v₁ : ι₁ → E) (v₂ : ι₂ → F)
    (hv₁ : Orthonormal 𝕜 v₁) (hv₂ : Orthonormal 𝕜 v₂)
    (i i' : ι₁) (j j' : ι₂) :
    inner 𝕜 (v₁ i ⊗ₜ[𝕜] v₂ j) (v₁ i' ⊗ₜ[𝕜] v₂ j') =
      (if i = i' ∧ j = j' then 1 else 0) := by
  sorry
