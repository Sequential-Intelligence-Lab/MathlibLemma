import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Submodule.eq_bot_of_forall {S : Submodule R M}
    (h : ∀ x ∈ S, x = (0 : M)) :
    S = ⊥ := by
  sorry
