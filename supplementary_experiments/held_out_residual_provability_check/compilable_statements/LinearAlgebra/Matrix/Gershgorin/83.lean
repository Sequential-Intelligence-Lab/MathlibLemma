import Mathlib

lemma Matrix_real_symmetric_has_real_eigenvalue
    {n : Type*} [Fintype n] [DecidableEq n]
    {A : Matrix n n ℝ} (hsym : A.transpose = A) :
    ∃ μ : ℝ, Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry