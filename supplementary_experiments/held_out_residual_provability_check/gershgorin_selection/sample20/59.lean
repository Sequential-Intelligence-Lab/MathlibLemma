import Mathlib

lemma Matrix_eigenvalue_of_transpose_fixed
    {K n : Type*} [NormedField K] [DecidableEq n] [Fintype n]
    (A : Matrix n n K) (μ : K)
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    Module.End.HasEigenvalue (Matrix.toLin' A.transpose) μ := by
  sorry