import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 2. Line derivative along scalar multiples
lemma lineDeriv_smul_dir
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : E → F} {x v : E} {c : ℝ} :
    lineDeriv ℝ f x (c • v) = c * lineDeriv ℝ f x v := by
  sorry
