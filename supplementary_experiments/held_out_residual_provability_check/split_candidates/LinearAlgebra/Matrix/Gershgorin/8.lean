import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma isClosed_preimage_norm_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (x : E) :
    IsClosed {y : E | ‖y‖ ≤ ‖x‖} := by
  sorry
