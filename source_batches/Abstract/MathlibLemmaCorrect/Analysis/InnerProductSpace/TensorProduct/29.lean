import Mathlib

lemma TensorProduct.inner_self_eq_sum_repr_sq_norm
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
    (x : E ⊗[𝕜] F) :
    inner 𝕜 x x =
      ∑ i, ‖(stdOrthonormalBasis 𝕜 E).toBasis.tensorProduct
        (stdOrthonormalBasis 𝕜 F).toBasis |>.repr x i‖^2 := by
  sorry
