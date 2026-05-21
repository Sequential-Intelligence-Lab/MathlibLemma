import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.opNorm_toLin_le_rowSum_norm
    {A : Matrix n n K} :
    ‖Matrix.toLin' A‖ ≤
      Finset.univ.sup (fun i : n => ∑ j, ‖A i j‖) := by
  sorry
