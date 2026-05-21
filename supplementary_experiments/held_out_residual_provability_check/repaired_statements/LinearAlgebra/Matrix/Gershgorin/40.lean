import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_ne_zero_of_invertible
    {A : Matrix n n K} [Invertible A] :
    A.det ≠ 0 := by
  sorry
