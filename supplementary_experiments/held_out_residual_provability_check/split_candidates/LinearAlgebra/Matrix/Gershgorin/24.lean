import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma LinearMap.ker_eq_bot_of_injective {f : M →ₗ[R] M}
    (hf : Function.Injective f) :
    LinearMap.ker f = ⊥ := by
  sorry
