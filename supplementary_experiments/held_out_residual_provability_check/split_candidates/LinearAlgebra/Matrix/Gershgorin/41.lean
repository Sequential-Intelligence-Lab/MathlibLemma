import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.invertible_of_det_ne_zero
    {A : Matrix n n K} (hA : A.det ≠ 0) :
    Invertible A := by
  sorry
