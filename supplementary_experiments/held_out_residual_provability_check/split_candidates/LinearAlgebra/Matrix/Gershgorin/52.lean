import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.col_sum_norm_bound_col_norm
    {A : Matrix n n K} (j : n) :
    ∑ i, ‖A i j‖ ≤ ‖A j j‖ + ∑ i ∈ Finset.univ.erase j, ‖A i j‖ := by
  sorry
