import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalue_le_opNorm_colSup
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ‖μ‖ ≤
      (Finset.univ.sup (fun j : n => ∑ i, ‖A i j‖)) := by
  sorry
