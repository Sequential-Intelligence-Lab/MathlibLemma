import Mathlib

lemma TensorProduct.norm_eq_iInf_sum_norm_smul_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E ⊗[𝕜] F) :
    ‖x‖ =
      ⨅ (s : Finset (E × F))
         (h : (∑ p in s, p.1 ⊗ₜ[𝕜] p.2) = x),
         (∑ p in s, ‖p.1‖ * ‖p.2‖) := by
  sorry
