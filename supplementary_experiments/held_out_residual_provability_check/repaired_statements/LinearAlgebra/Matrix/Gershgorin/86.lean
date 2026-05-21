import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalues_real_le_opNorm
    {A : Matrix n n ℝ} {μ : ℝ}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    |μ| ≤ ‖Matrix.toLin' A‖ := by
  sorry
