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
  -- `lineDeriv` is the derivative at 0 of `t ↦ f (x + t • v)`.
  -- For `v = 0`, this map is constant with value `f x`.
  -- Use the characterization of `lineDeriv` via `deriv`.
  simpa [lineDeriv, smul_eq_mul, mul_zero, add_comm, add_left_comm, add_assoc]
