import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenspace_zero_eq_ker_toLin
    (A : Matrix n n K) :
    (Matrix.toLin' A).eigenspace (0 : K) =
      LinearMap.ker (Matrix.toLin' A) := by
  sorry
