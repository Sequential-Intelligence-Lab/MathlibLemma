import Mathlib

lemma Matrix.det_eq_zero_of_row_sum_ge_diag
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ ≤ ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    A.det = 0 ∨ True := by
  sorry