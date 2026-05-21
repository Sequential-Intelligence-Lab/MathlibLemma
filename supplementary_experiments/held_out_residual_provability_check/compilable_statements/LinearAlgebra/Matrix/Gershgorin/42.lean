import Mathlib

lemma Matrix.eigenvalues_bounded_by_row_sums
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ i, ‖μ‖ ≤ ‖A i i‖ + ∑ j ∈ Finset.univ.erase i, ‖A i j‖ := by
  sorry