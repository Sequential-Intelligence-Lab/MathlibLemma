import Mathlib

lemma fixed_matrix_eigenvalue_iff
    {K n : Type*} [Field K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) (μ : K) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ ↔
      ∃ v ≠ (0 : n → K), A.mulVec v = μ • v := by
  sorry