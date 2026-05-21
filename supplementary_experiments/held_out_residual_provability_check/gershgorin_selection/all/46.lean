import Mathlib

lemma Matrix.det_ne_zero_of_col_diag_strict_dom
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K}
    (h : ∀ k, ∑ i ∈ Finset.univ.erase k, ‖A i k‖ < ‖A k k‖) :
    A.det ≠ 0 := by
  sorry