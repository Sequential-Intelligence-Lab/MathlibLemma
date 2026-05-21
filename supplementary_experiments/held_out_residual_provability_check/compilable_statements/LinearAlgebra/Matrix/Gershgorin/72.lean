import Mathlib

lemma Matrix.det_eq_prod_diagonal_of_upperTriangular
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n] [LT n]
    {A : Matrix n n K}
    (h : ∀ i j, i > j → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry