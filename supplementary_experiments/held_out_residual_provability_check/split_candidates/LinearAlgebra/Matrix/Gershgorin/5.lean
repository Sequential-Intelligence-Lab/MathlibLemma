import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_union_closedBall_subset
    {E : Type*} [PseudoMetricSpace E]
    (x y : E) (r s : ℝ) :
    Metric.closedBall x r ∪ Metric.closedBall y s ⊆
      Metric.closedBall x (r + ‖x - y‖ + s) := by
  sorry
