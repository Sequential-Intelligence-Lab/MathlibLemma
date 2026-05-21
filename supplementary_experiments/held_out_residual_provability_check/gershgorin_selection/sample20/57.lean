import Mathlib

lemma Matrix_eigenvalue_in_spectrum_fixed
    {K n : Type*} [NormedField K] [DecidableEq n] [Fintype n]
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    μ ∈ spectrum K (Matrix.toLin' A) := by
  sorry