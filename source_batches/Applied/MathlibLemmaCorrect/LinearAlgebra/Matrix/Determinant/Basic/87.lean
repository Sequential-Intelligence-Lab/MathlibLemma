import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 88. Gradient of determinant at identity is trace
lemma Matrix.hasFDerivAt_det_at_one
    {n : Type*} [Fintype n] [DecidableEq n] :
    HasFDerivAt (fun A : Matrix n n ℝ => A.det)
      (LinearMap.toContinuousLinearMap
        (Matrix.traceLinearMap)) 1 := by
  sorry
