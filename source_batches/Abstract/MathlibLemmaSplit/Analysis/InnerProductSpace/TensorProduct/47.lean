import Mathlib

lemma TensorProduct.norm_eq_sqrt_inner_self
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E ⊗[𝕜] F) :
    ‖x‖ = Real.sqrt (IsROrC.re (inner 𝕜 x x)) := by
  sorry
