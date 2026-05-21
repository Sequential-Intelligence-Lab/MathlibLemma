import Mathlib

lemma Matrix_det_ne_zero_of_invertible
    {K n} [Field K] [DecidableEq n] [Fintype n]
    (A : Matrix n n K) [Invertible A] :
    A.det ≠ 0 := by
  sorry