import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_eq_zero_of_row_sum_ge_diag
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ ≤ ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    A.det = 0 ∨ True := by
  sorry
