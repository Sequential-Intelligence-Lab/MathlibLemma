import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Module.End.eigenspace_ne_bot_of_hasEigenvalue
    (f : Module.End M) {μ : R}
    (hμ : Module.End.HasEigenvalue f μ) :
    f.eigenspace μ ≠ ⊥ := by
  sorry
