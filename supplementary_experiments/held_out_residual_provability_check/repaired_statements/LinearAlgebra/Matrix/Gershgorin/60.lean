import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalues_transpose_eq
    {A : Matrix n n K} :
    spectrum K (Matrix.toLin' A) =
      spectrum K (Matrix.toLin' A.transpose) := by
  sorry
