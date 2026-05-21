import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.ker_sub_eq_eigenspace (f : Module.End M) (μ : R) :
    LinearMap.ker (f - μ • LinearMap.id) = f.eigenspace μ := by
  sorry
