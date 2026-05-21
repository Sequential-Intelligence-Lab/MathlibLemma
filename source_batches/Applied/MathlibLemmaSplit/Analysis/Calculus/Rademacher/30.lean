import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 31. Differentiability of norm function away from origin including fderiv computation
lemma hasFDerivAt_norm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [InnerProductSpace ℝ E]
    {x : E} (hx : x ≠ 0) :
    HasFDerivAt (fun y : E => ‖y‖) (ContinuousLinearMap.smulRight
      (ContinuousLinearMap.id ℝ E) (‖x‖⁻¹) ∘L
      ContinuousLinearMap.projKer (LinearIsometry.isometry (LinearIsometry.id)) x) x := by
  sorry
