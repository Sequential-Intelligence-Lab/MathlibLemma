import Mathlib

lemma Matrix.isUnit_det_iff_invertible
    {K n} [DecidableEq n] [Fintype n] [Field K] {A : Matrix n n K} :
    IsUnit A.det ↔ Nonempty (Invertible A) := by
  sorry