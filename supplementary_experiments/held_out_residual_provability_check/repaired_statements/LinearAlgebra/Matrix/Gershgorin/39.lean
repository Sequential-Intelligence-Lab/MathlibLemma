import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.hasEigenvalue_of_det_sub_eq_zero
    {A : Matrix n n K} {μ : K}
    (hμ : (A - μ • (1 : Matrix n n K)).det = 0) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry
