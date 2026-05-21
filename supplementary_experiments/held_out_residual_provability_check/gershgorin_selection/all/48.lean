import Mathlib

lemma Matrix_det_ne_zero_of_no_zero_eigenvalue
    {K n : Type*} [NormedField K] [DecidableEq n] [Fintype n]
    {A : Matrix n n K}
    (h : ¬ Module.End.HasEigenvalue (Matrix.toLin' A) (0 : K)) :
    A.det ≠ 0 := by
  sorry