import Mathlib

lemma Matrix_eigenvalue_mem_closedBall_of_col
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) (μ : K)
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ j, μ ∈ Metric.closedBall (A j j) (∑ i ∈ Finset.univ.erase j, ‖A i j‖) := by
  sorry