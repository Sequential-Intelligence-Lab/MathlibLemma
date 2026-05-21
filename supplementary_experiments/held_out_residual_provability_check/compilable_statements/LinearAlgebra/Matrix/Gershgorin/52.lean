import Mathlib

lemma Matrix.col_sum_norm_bound_col_norm
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) (j : n) :
    ∑ i, ‖A i j‖ ≤ ‖A j j‖ + ∑ i ∈ Finset.univ.erase j, ‖A i j‖ := by
  sorry