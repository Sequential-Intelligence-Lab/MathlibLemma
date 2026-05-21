import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma subset_closedBall_of_norm_sub_le {E : Type*} [PseudoMetricSpace E]
    (x : E) {r : ℝ} (hr : 0 ≤ r) :
    {y : E | ‖y - x‖ ≤ r} ⊆ Metric.closedBall x r := by
  sorry
