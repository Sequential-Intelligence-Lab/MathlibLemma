import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Module.End.hasEigenvalue_of_hasEigenvector
    (f : Module.End M) {μ : R} {v : M}
    (hv : v ≠ 0) (h : f v = μ • v) :
    Module.End.HasEigenvalue f μ := by
  sorry
