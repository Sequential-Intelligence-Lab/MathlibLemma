import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.eigenspace_le_ker_sub (f : Module.End M) (μ : R) :
    f.eigenspace μ ≤ LinearMap.ker (f - μ • LinearMap.id) := by
  sorry
