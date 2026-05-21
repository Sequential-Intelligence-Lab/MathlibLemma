import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 94. Differentiability of sup-convolution regularization of Lipschitz function
lemma differentiable_supConvolution_Lipschitz
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) (ε : ℝ) (hε : 0 < ε) :
    Differentiable ℝ (fun x => supᵣ (fun y => f y - (‖x - y‖^2) / (2 * ε))) := by
  sorry
