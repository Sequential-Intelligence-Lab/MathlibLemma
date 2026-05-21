import Mathlib

lemma matrix_hasEigenvalue_of_det_sub_eq_zero
    {K n} [Field K] [DecidableEq n] [Fintype n]
    (A : Matrix n n K) (μ : K)
    (hμ : (A - μ • (1 : Matrix n n K)).det = 0) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry