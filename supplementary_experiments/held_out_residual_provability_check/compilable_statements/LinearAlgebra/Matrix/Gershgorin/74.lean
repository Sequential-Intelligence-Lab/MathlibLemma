import Mathlib

lemma Matrix.det_eq_zero_of_row_linearDep
    {K n : Type*} [NormedField K] [DecidableEq n] [Fintype n]
    {A : Matrix n n K}
    (h : ¬ LinearIndependent K (fun i : n => fun j : n => A i j)) :
    A.det = 0 := by
  sorry