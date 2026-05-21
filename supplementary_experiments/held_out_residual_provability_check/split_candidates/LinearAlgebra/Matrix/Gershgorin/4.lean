import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_subset_closedBall_add {E : Type*} [PseudoMetricSpace E]
    (x : E) {r s : ℝ} (hrs : r ≤ s) :
    Metric.closedBall x r ⊆ Metric.closedBall x s := by
  sorry
