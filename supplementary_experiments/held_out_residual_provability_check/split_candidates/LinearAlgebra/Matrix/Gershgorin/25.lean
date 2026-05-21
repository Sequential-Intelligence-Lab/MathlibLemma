import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.range_eq_top_of_surjective {f : M →ₗ[R] M}
    (hf : Function.Surjective f) :
    LinearMap.range f = ⊤ := by
  sorry
