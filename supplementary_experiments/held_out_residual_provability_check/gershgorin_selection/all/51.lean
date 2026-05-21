import Mathlib

lemma Matrix.row_sum_norm_bound_row_norm
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) (i : n) :
    ∑ j, ‖A i j‖ ≤ ‖A i i‖ + ∑ j ∈ Finset.univ.erase i, ‖A i j‖ := by
  sorry