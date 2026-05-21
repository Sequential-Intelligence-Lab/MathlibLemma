import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Module.End.isEigenvalue_iff_isEigenvector
    (f : Module.End M) (μ : R) :
    Module.End.HasEigenvalue f μ ↔
      ∃ v ≠ (0 : M), f v = μ • v := by
  sorry
