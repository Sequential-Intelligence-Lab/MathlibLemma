import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma norm_mul_sub_norm_mul_le_add {x y z w : K} :
    ‖x * y - z * w‖ ≤ ‖x - z‖ * ‖y‖ + ‖w‖ * ‖y - w‖ := by
  sorry
