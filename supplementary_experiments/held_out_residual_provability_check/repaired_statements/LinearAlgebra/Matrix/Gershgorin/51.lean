import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.row_sum_norm_bound_row_norm
    {A : Matrix n n K} (i : n) :
    ∑ j, ‖A i j‖ ≤ ‖A i i‖ + ∑ j ∈ Finset.univ.erase i, ‖A i j‖ := by
  sorry
