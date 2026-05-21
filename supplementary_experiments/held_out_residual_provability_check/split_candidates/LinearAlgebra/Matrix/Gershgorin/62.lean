import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_ne_zero_iff_linearIndependent_rows
    {A : Matrix n n K} :
    A.det ≠ 0 ↔
      LinearIndependent K (fun i : n => A.mulVec (Matrix.stdBasisVector K n i)) := by
  sorry
