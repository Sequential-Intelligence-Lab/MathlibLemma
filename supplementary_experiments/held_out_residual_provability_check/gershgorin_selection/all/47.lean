import Mathlib

lemma Matrix.det_eq_zero_of_exists_eigenvalue_zero
    {K n : Type*} [DecidableEq n] [Fintype n] [NormedField K]
    {A : Matrix n n K}
    (h : Module.End.HasEigenvalue (Matrix.toLin' A) (0 : K)) :
    A.det = 0 := by
  sorry