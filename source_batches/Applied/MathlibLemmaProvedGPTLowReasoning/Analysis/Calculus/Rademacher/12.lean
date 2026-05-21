import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 13. Line derivative is 0 along direction 0
lemma lineDeriv_zero_dir
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : E → F) (x : E) :
    lineDeriv ℝ f x 0 = 0 := by
  -- Unfold the definition and use that the line map is constant when the direction is 0.
  simpa [lineDeriv]