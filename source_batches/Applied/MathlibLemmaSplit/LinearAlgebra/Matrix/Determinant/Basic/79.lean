import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 80. Determinant of sum of two rank-one matrices generically nonzero
lemma Matrix.det_vecMulVec_add_vecMulVec_generic
    {K} [Field K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (u₁ u₂ v₁ v₂ : n → K)
    (h : ∀ a b, a • u₁ + b • u₂ ≠ 0) :
    (Matrix.vecMulVec u₁ v₁ + Matrix.vecMulVec u₂ v₂).det ≠ 0 := by
  sorry
