import Mathlib

lemma Matrix.det_eq_zero_of_col_linearDep_fixed
    {K n : Type*}
    [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K}
    (h : ¬ LinearIndependent K (fun j : n => fun i : n => A i j)) :
    A.det = 0 := by
  sorry