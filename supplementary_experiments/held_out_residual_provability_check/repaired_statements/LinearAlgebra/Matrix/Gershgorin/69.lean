import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.diagonal_strictly_dominant_of_row
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    ∀ k, A k k ≠ 0 := by
  sorry
