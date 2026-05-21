import Mathlib

open scoped TensorProduct

/--
This formulation is incorrect due to the "diamond problem."
The explicit instances `[NormedAddCommGroup (E ⊗[ℝ] F)]` and `[NormedSpace ℝ (E ⊗[ℝ] F)]`
conflict with the canonical instances automatically synthesized from the
`[InnerProductSpace]` structure on E and F.
-/
lemma TensorProduct.enorm_tmul_le_mul
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [NormedAddCommGroup (E ⊗[ℝ] F)] [NormedSpace ℝ (E ⊗[ℝ] F)]
    (x : E) (y : F) :
    ‖(x ⊗ₜ[ℝ] y : E ⊗[ℝ] F)‖ ≤ ‖x‖ * ‖y‖ := by
  sorry
