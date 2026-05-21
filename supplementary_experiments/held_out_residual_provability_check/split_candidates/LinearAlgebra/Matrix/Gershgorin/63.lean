import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.isUnit_det_iff_invertible
    {A : Matrix n n K} :
    IsUnit A.det ↔ Nonempty (Invertible A) := by
  sorry
