import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.mem_ker_iff_apply_eq_zero {f : M →ₗ[R] M} {x : M} :
    x ∈ LinearMap.ker f ↔ f x = 0 := by
  sorry
