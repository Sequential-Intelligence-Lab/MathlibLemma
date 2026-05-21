import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalue_iff {A : Matrix n n K} {μ : K} :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ ↔
      ∃ v ≠ (0 : n → K), A.mulVec v = μ • v := by
  sorry
