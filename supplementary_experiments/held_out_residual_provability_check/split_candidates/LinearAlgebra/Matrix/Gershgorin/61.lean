import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_ne_zero_iff_linearIndependent_cols
    {A : Matrix n n K} :
    A.det ≠ 0 ↔
      LinearIndependent K (fun j : n => Aᵀ.mulVec (Matrix.stdBasisVector K n j)) := by
  sorry
