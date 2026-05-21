import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.exists_nonzero_eigenvalue_of_not_nilpotent
    {A : Matrix n n K}
    (h : ¬ IsNilpotent (Matrix.toLin' A)) :
    ∃ μ ≠ 0, Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry
