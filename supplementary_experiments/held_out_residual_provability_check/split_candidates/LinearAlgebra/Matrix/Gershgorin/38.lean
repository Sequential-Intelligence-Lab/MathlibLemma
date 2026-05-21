import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvector_iff {A : Matrix n n K} {μ : K} {v : n → K} :
    (A.mulVec v = μ • v ∧ v ≠ 0) ↔
      Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry
