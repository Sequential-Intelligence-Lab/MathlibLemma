import Mathlib

lemma Matrix_eigenvalue_mem_closedBall_of_row
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ i, μ ∈ Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry