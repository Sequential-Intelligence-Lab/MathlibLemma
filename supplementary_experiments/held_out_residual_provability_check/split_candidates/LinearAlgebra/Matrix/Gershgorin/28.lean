import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.comp_self_eq_id_iff_involutive
    {f : M →ₗ[R] M} :
    f.comp f = LinearMap.id ↔ ∀ x, f (f x) = x := by
  sorry
