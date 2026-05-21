import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_subset_preimage_norm_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (x : E) (r : ℝ) :
    Metric.closedBall x r ⊆ {y : E | ‖y‖ ≤ ‖x‖ + r} := by
  sorry
