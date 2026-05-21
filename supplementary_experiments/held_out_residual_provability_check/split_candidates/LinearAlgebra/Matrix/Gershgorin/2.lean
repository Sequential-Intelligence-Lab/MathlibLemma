import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma mem_closedBall_iff_norm_sub_le' {E : Type*} [PseudoMetricSpace E]
    {x y : E} {r : ℝ} :
    x ∈ Metric.closedBall y r ↔ ‖x - y‖ ≤ r := by
  sorry
