import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_ne_zero_of_row_diag_strict_dom
    {A : Matrix n n K}
    (h : ∀ k, ∑ j ∈ Finset.univ.erase k, ‖A k j‖ < ‖A k k‖) :
    A.det ≠ 0 := by
  sorry
