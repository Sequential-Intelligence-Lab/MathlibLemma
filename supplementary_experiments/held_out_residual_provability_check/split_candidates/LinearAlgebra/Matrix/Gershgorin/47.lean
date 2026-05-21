import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_eq_zero_of_exists_eigenvalue_zero
    {A : Matrix n n K}
    (h : Module.End.HasEigenvalue (Matrix.toLin' A) 0) :
    A.det = 0 := by
  sorry
