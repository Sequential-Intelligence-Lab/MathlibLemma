import Mathlib

lemma Matrix_eigenvalues_transpose_eq
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) :
    spectrum K (Matrix.toLin' A) =
      spectrum K (Matrix.toLin' A.transpose) := by
  sorry