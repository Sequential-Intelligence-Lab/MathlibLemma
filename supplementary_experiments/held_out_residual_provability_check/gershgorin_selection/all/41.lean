import Mathlib

lemma matrix_invertible_of_det_ne_zero
    {K : Type*} {n : Type*} [DecidableEq n] [Fintype n] [Field K]
    (A : Matrix n n K) (hA : A.det ≠ 0) :
    Nonempty (Invertible A) := by
  sorry