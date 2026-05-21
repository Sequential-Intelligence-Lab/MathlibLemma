import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.mem_range_iff_exists_preimage {f : M →ₗ[R] M} {y : M} :
    y ∈ LinearMap.range f ↔ ∃ x, f x = y := by
  sorry
