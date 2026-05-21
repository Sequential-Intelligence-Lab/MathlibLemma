import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalues_bounded_by_col_sums
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ j, ‖μ‖ ≤ ‖A j j‖ + ∑ i ∈ Finset.univ.erase j, ‖A i j‖ := by
  sorry
